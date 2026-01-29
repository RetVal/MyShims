#include <CoreGraphics/CoreGraphics.h>
#include "clipper.hpp"
#include "CGPathExtension.h"
#include "CGPathRandomAccess.hpp"
#include "CGPathRandomAccessSubpath.hpp"
#include <cassert>
#include <iostream>
#include <cstdio>

namespace {
static float interpolate_values_for_point(const My::ClipperLib::IntPoint& p1,
                                          const My::ClipperLib::IntPoint& p2,
                                          const My::ClipperLib::IntPoint& p3,
                                          float value1,
                                          float value2) {
    if (std::abs(value1 - value2) > 1.0f) {
        if (value1 != 0.0f && value2 == 0.0f) {
            value2 = std::ceil(value1) + 1.0f;
        } else if (value1 == 0.0f) {
            value1 = std::ceil(value2) + 1.0f;
        }
    }
    
    My::ClipperLib::cInt dx = p2.X - p1.X;
    My::ClipperLib::cInt dy = p2.Y - p1.Y;
    
    My::ClipperLib::cInt px = p3.X - p1.X;
    My::ClipperLib::cInt py = p3.Y - p1.Y;
    
    float projection_length = static_cast<float>(dx * px + dy * py);
    float segment_length_squared = static_cast<float>(dx * dx + dy * dy);
    
    float t = segment_length_squared != 0.0f ? (projection_length / segment_length_squared) : 0.0f;
    
    t = std::clamp(t, 0.0f, 1.0f);
    
    return (1.0f - t) * value1 + t * value2;
}

static void interpolate_intersection_metadata_for_point(My::ClipperLib::IntPoint const& p1,
                                                        My::ClipperLib::IntPoint const& p2,
                                                        My::ClipperLib::IntPoint & p3,
                                                        size_t & intersection_count) {
    My::ClipperLib::PointInfo info1 = p1.Info;
    My::ClipperLib::PointInfo info2 = p2.Info;
    My::ClipperLib::PointInfo &info3 = p3.Info;
    
    for (const auto& value1 : info1.infos) {
        if (value1.first != -1) {
            for (const auto& value2 : info2.infos) {
                if (value1.first == value2.first ||
                    abs(value1.second - value2.second) <= 1 ||
                    value2.second == 0 ||
                    value1.second == 0) {
                    assert(intersection_count < 2 && "intersectionCount < 2");
                    info3.infos[intersection_count].first = value1.first;
                    float interpolate_value = interpolate_values_for_point(p1, p2, p3, value1.second, value2.second);
                    info3.infos[intersection_count].second = interpolate_value;
                    intersection_count +=1;
                    break;
                }
            }
        }
    }
}


static void interpolate_intersection_metadata(My::ClipperLib::IntPoint& p1,
                                              My::ClipperLib::IntPoint& p2,
                                              My::ClipperLib::IntPoint& p3,
                                              My::ClipperLib::IntPoint& p4,
                                              My::ClipperLib::IntPoint& p5) {
    size_t intersection_count = 0;
    interpolate_intersection_metadata_for_point(p1, p2, p5, intersection_count);
    interpolate_intersection_metadata_for_point(p3, p4, p5, intersection_count);
}

static CGAffineTransform transform_for_bounds(CGRect bounds) {
    
    CGAffineTransform transform = CGAffineTransformIdentity;
    
    CGFloat x = bounds.origin.x;
    CGFloat y = bounds.origin.y;
    CGFloat width = bounds.size.width;
    CGFloat height = bounds.size.height;
    
    if (x < INFINITY || y < INFINITY) {
        if (width < 0 && height < 0 ) {
            width = fmax(width, -width);
            height = fmax(height, -height);
        }
        x = x > 0 ? std::floor(x) : std::ceil(x);
        y = y > 0 ? std::floor(y) : std::ceil(y);
        width = std::ceil(width + bounds.origin.x) - x;
        height = std::ceil(height + bounds.origin.y) - y;
    }
    
    // Calculate scale factor
    double scale = 1063256064 / fmax(width, height);
    
    // Set transform matrix
    transform.a = scale;
    transform.b = 0;
    transform.c = 0;
    transform.d = scale;
    transform.tx = x * -scale + width * 0.5 * -scale;
    transform.ty = y * -scale + height * 0.5 * -scale;
    
    return transform;
}

template <typename PathContainer>
static CGAffineTransform clip(My::ClipperLib::ClipType clipType,
                              const CGPath* subjectPath,
                              bool subjectEvenOddFillRule,
                              bool subjectIsClosed,
                              const CGPath* clipPath,
                              bool clipEvenOddFillRule,
                              bool clipIsClosed,
                              CGPathRandomAccess& subjectAccess,
                              PathContainer& clipperPaths) {
    CGAffineTransform transform = CGAffineTransformIdentity;
    
    CGRect combinedBounds = CGRectZero;
    
    
    if (!clipPath) {
        // Get clipPath bounding box
        combinedBounds = CGPathGetBoundingBox(subjectPath);
    } else {
        CGRect subjectBounds = CGPathGetBoundingBox(subjectPath);
        CGRect clipBounds = CGPathGetBoundingBox(clipPath);
        
        // Check if bounding boxes are valid
        if (subjectBounds.origin.x >= INFINITY ||
            subjectBounds.origin.y >= INFINITY) {
            // Use clipPath bounding box
            combinedBounds = clipBounds;
        } else if (clipBounds.origin.x >= INFINITY ||
                   clipBounds.origin.y >= INFINITY) {
            // Use subjectPath bounding box
            combinedBounds = subjectBounds;
        } else { /// no checked
            // Calculate min and max of both bounding boxes
            CGPoint minPoint = CGPointMake(
                                           fmin(subjectBounds.origin.x, clipBounds.origin.x),
                                           fmin(subjectBounds.origin.y, clipBounds.origin.y)
                                           );
            
            // Calculate bounding box size
            CGSize size = CGSizeMake(
                                     fmax(subjectBounds.origin.x + subjectBounds.size.width,
                                          clipBounds.origin.x + clipBounds.size.width) - minPoint.x,
                                     fmax(subjectBounds.origin.y + subjectBounds.size.height,
                                          clipBounds.origin.y + clipBounds.size.height) - minPoint.y
                                     );
            
            // Create combined bounding box
            combinedBounds = CGRectMake(minPoint.x, minPoint.y, size.width, size.height);
        }
    }
    
    transform = transform_for_bounds(combinedBounds);
    
    My::ClipperLib::Clipper clipper;
    
    if (clipIsClosed) {
        clipper.InterpolateIntersectionFunction(interpolate_intersection_metadata);
        clipper.PreserveCollinear(true);
    }
    
    CFRange range = subjectAccess.add_path(subjectPath, transform, true);
    
    auto subjectClipperPaths = subjectAccess.clipper_paths_for_subpath_range(range, transform, true);
    
    clipper.AddPaths(subjectClipperPaths, My::ClipperLib::PolyType::ptSubject, true);
    
    if (clipPath) {
        CFRange clipPathRange = subjectAccess.add_path(clipPath, transform, true);
        
        auto clipClipperPaths = subjectAccess.clipper_paths_for_subpath_range(clipPathRange, transform, true);
        
        clipper.AddPaths(clipClipperPaths, My::ClipperLib::ptClip, true);
    }
    
    clipper.Execute(clipType, clipperPaths,
                    subjectEvenOddFillRule ? My::ClipperLib::pftEvenOdd : My::ClipperLib::pftNonZero,
                    clipEvenOddFillRule ? My::ClipperLib::pftEvenOdd : My::ClipperLib::pftNonZero);
    
    return transform;
}
}

static CGPathRef pathCreateCopyByClippingWithPath(My::ClipperLib::ClipType clipType,
                                                  const CGPath* subjectPath,
                                                  bool subjectEvenOddFillRule,
                                                  const CGPath* clipPath,
                                                  bool clipEvenOddFillRule) {
    
    if (!subjectPath || !clipPath) return nullptr;
    
    CGPathRandomAccess subjectAccess;
    std::vector<std::vector<My::ClipperLib::IntPoint>> paths;
    
    CGAffineTransform transform = clip(clipType,
                                       subjectPath,
                                       subjectEvenOddFillRule,
                                       false,
                                       clipPath,
                                       clipEvenOddFillRule,
                                       true,
                                       subjectAccess,
                                       paths);
    
    CGPathRef resultPath = subjectAccess.new_cgpath_from_clipper(paths, transform);
    
    return resultPath;
}


// Path union operation
CGPathRef MyCGPathCreateCopyByUnioningPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule) {
    My::ClipperLib::ClipType clipType = My::ClipperLib::ctUnion;
    return pathCreateCopyByClippingWithPath(clipType, path, evenOddFillRule, maskPath, evenOddFillRule);
}

// Path intersection operation
CGPathRef MyCGPathCreateCopyByIntersectingPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule) {
    My::ClipperLib::ClipType clipType = My::ClipperLib::ctIntersection;
    return pathCreateCopyByClippingWithPath(clipType, path, evenOddFillRule, maskPath, evenOddFillRule);
}

// Path difference operation
CGPathRef MyCGPathCreateCopyBySubtractingPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule) {
    My::ClipperLib::ClipType clipType = My::ClipperLib::ctDifference;
    return pathCreateCopyByClippingWithPath(clipType, path, evenOddFillRule, maskPath, evenOddFillRule);
}


CGPathRef MyCGPathCreateCopyBySymmetricDifferenceOfPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule) {
    My::ClipperLib::ClipType clipType = My::ClipperLib::ctXor;
    return pathCreateCopyByClippingWithPath(clipType, path, evenOddFillRule, maskPath, evenOddFillRule);
}

CGPathRef MyCGPathCreateCopyByNormalizing(CGPathRef path, bool evenOddFillRule) {
    if (!path) return nullptr;
    
    CGPathRandomAccess subjectAccess;
    std::vector<std::vector<My::ClipperLib::IntPoint>> paths;
    
    CGAffineTransform transform = clip(My::ClipperLib::ctUnion,
                                       path,
                                       evenOddFillRule,
                                       false,
                                       NULL,
                                       evenOddFillRule,
                                       true,
                                       subjectAccess,
                                       paths);
    
    CGPathRef resultPath = subjectAccess.new_cgpath_from_clipper(paths, transform);
    return resultPath;
}


#if DEBUG
void pPath(const std::vector<My::ClipperLib::IntPoint>& points) {
    std::string result = "";
    for (size_t i = 0; i < points.size(); ++i) {
        auto point = points[i];
        result += "[" + std::to_string(i) + "]: " + point.debugDescription() + "\n";
    }
    printf("%s", result.c_str());
}
#endif

