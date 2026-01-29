#include "CGPathRandomAccess.hpp"
#include <CoreGraphics/CoreGraphics.h>
#include <vector>

namespace {
/**
 * Subdivides a cubic Bezier curve with granularity controlled by flatness.
 * Uses forward differencing to iteratively compute interpolation points on the curve.
 *
 * @param flatness Flatness threshold controlling subdivision precision; smaller values produce finer subdivision.
 * @param points 4 CGPoints representing the cubic Bezier control points (p0, p1, p2, p3).
 * @param callback Callback for each subdivision point, with the point's coordinates and corresponding t parameter (0~1).
 */
static void subdivide_bezier_with_flatness(double flatness, const CGPoint* points, void (^callback)(CGPoint, double)) {
    CGPoint p0 = points[0];
    CGPoint p1 = points[1];
    CGPoint p2 = points[2];
    CGPoint p3 = points[3];
    
    // Compute squared lengths of two second-order difference vectors
    double dx1 = (p2.x - p1.x) - (p1.x - p0.x);
    double dy1 = (p2.y - p1.y) - (p1.y - p0.y);
    double dx2 = (p3.x - p2.x) - (p2.x - p1.x);
    double dy2 = (p3.y - p2.y) - (p2.y - p1.y);
    
    double maxDistSq = fmax(dx1 * dx1 + dy1 * dy1, dx2 * dx2 + dy2 * dy2) * 9.0 * 0.0625;
    double flatnessSq = flatness * flatness;
    
    if (maxDistSq > flatnessSq) {
        // Difference vector computation
        double ddx = (p1.x - p0.x) + dx1;
        double ddy = (p1.y - p0.y) + dy1;
        
        double dx3 = (p3.x - p2.x) - (p2.x - p1.x) - dx1;
        double dy3 = (p3.y - p2.y) - (p2.y - p1.y) - dy1;
        
        ddx = ddx * 3.0 + dx3;
        ddy = ddy * 3.0 + dy3;
        
        dx1 = (dx1 + dx3) * 6.0;
        dy1 = (dy1 + dy3) * 6.0;
        
        dx3 *= 6.0;
        dy3 *= 6.0;
        
        double steps = 1.0;
        double t = 1.0;
        double dist = maxDistSq;
        
        while (dist > flatnessSq && steps < 32768.0) {
            dx3 *= 0.125;
            dy3 *= 0.125;
            dx1 *= 0.25;
            dy1 *= 0.25;
            ddx *= 0.5;
            ddy *= 0.5;
            
            dx1 -= dx3;
            dy1 -= dy3;
            
            ddx -= dx1 * 0.5;
            ddy -= dy1 * 0.5;
            
            dist *= 0.0625;
            steps *= 2.0;
        }
        
        CGPoint current = p0;
        for (int i = 1; i < (int)steps; ++i) {
            current.x += ddx;
            current.y += ddy;
            
            ddx += dx1;
            ddy += dy1;
            
            dx1 += dx3;
            dy1 += dy3;
            
            t = i / steps;
            callback(current, t);
        }
    }
    
    callback(p3, 1.0);
}

static CGPoint QuadCurvePoint(CGPoint p1, CGPoint p2) {
    CGFloat x = (p2.x - p1.x) * (2.0 / 3.0) + p1.x;
    CGFloat y = (p2.y - p1.y) * (2.0 / 3.0) + p1.y;
    return CGPointMake(x, y);
}
}

My::ClipperLib::Paths
CGPathRandomAccess::clipper_paths_for_subpath_range(CFRange range,
                                                    CGAffineTransform transform,
                                                    bool closePath) const {
    My::ClipperLib::Paths clipperPaths;
    
    if (range.length == 0) {
        return clipperPaths;
    }
    
    size_t endIndex = range.location + range.length;
    
    for (size_t subpathIndex = range.location; subpathIndex < endIndex; subpathIndex++) {
        
        const CGPathRandomAccessSubpath& subpath = subpaths[subpathIndex];
        std::vector<My::ClipperLib::IntPoint> clipperPath;
        if (!subpath.elements.empty()) {
            
            for (size_t element_index = 0; element_index < subpath.elements.size(); element_index++) {
                if (element_index == 0) {
                    CGPoint point = subpath.points[element_index];
                    
                    CGPoint transformedPoint = CGPointApplyAffineTransform(point, transform);
                    
                    My::ClipperLib::IntPoint clipperPoint = My::ClipperLib::IntPoint(transformedPoint.x, transformedPoint.y,
                                                                             {{subpathIndex, 0}, {-1, -1}});
                    clipperPath.push_back(clipperPoint);
                }
                CGPathRandomAccessElement element = subpath.elements[element_index];
                if (!element.is_curve) {
                    size_t point_index = (element.points_begin_index + 1)  % subpath.points.size();
                    
                    CGPoint point = subpath.points[point_index];
                    
                    CGPoint transformedPoint = CGPointApplyAffineTransform(point, transform);
                    My::ClipperLib::IntPoint clipperPoint = My::ClipperLib::IntPoint(transformedPoint.x, transformedPoint.y,
                                                                             {{subpathIndex, element_index + 1}, {-1, -1}});
                    clipperPath.push_back(clipperPoint);
                } else {
                    CGPoint p0 = subpath.points[element.points_begin_index];
                    CGPoint p1 = subpath.points[element.points_begin_index + 1];
                    CGPoint p2 = subpath.points[element.points_begin_index + 2];
                    CGPoint p3 = subpath.points[element.points_begin_index + 3];
                    
                    // Compute bounding box
                    CGFloat minX = fmin(fmin(p0.x, p1.x), fmin(p2.x, p3.x));
                    CGFloat maxX = fmax(fmax(p0.x, p1.x), fmax(p2.x, p3.x));
                    CGFloat minY = fmin(fmin(p0.y, p1.y), fmin(p2.y, p3.y));
                    CGFloat maxY = fmax(fmax(p0.y, p1.y), fmax(p2.y, p3.y));
                    
                    // Max bounding edge length as curve scale
                    CGFloat maxExtent = fmax(maxX - minX, maxY - minY);
                    
                    // Flatness estimation (controls subdivision granularity)
                    CGFloat flatness = fmin(maxExtent * 0.002, 0.6);
                    My::ClipperLib::PointInfo info = {{subpathIndex, 0}, {-1, -1}};
                    subdivide_bezier_with_flatness(flatness, &subpath.points[element.points_begin_index], [&clipperPath, transform, &info, element_index](CGPoint point, double value) {
                        info.infos[0].second = element_index + value;
                        CGPoint transformedPoint = CGPointApplyAffineTransform(point, transform);
                        My::ClipperLib::IntPoint clipperPoint = My::ClipperLib::IntPoint(transformedPoint.x, transformedPoint.y, info);
                        clipperPath.push_back(clipperPoint);
                    });
                }
            }
        }
        
        if (closePath && clipperPath.size() >= 2) {
            // Add closing segment (connect last point to first point)
            if (clipperPath.front().X == clipperPath.back().X &&
                clipperPath.front().Y == clipperPath.back().Y) {
                clipperPath.pop_back();
            }
        }
        clipperPaths.push_back(clipperPath);
    }
    
    return clipperPaths;
}

CFRange CGPathRandomAccess::add_path(const CGPath* path,
                                     CGAffineTransform transform,
                                     bool isClosed) {
    size_t initialSubpathCount = subpaths.size();
    __block CGPathRandomAccessSubpath *currentSubPath;
    
    __block CGPoint *points;
    
    CGPathApplyWithBlock(path, ^(const CGPathElement* element) {
        switch (element->type) {
            case kCGPathElementMoveToPoint: { // 0
                if (subpaths.size() <= initialSubpathCount || !isClosed) {
                    //
                } else if (!subpaths.empty()) {
                    CGPathRandomAccessSubpath &subpath = subpaths.back();
                    subpath.close_if_needed();
                }
                subpaths.emplace_back();
                currentSubPath = &subpaths.back();
                currentSubPath->unClosed = true;
                points = element->points;
                currentSubPath->points.push_back(points[0]);
                break;
            }
                
            case kCGPathElementAddLineToPoint: { // 1
                if (currentSubPath->elements.size() < 2 || currentSubPath->elements.back().is_curve) {
                    //
                } else { // Check if three points are collinear
                    CGPoint firstPoint = currentSubPath->points[1];
                    CGPoint transformedFirstPoint = CGPointApplyAffineTransform(firstPoint, transform);
                    
                    CGPoint point = element->points[0];
                    CGPoint transformedPoint = CGPointApplyAffineTransform(point, transform);
                    
                    CGPoint currentPoint = currentSubPath->points.back();
                    CGPoint transformedCurrentPoint = CGPointApplyAffineTransform(currentPoint, transform);
                    
                    CGFloat cross_x = (transformedCurrentPoint.x - transformedPoint.x) * (transformedFirstPoint.y - transformedCurrentPoint.y);
                    CGFloat cross_y = (transformedCurrentPoint.y - transformedPoint.y) * (transformedFirstPoint.x - transformedCurrentPoint.x);
                    if (cross_x == cross_y) {
                        currentSubPath->points.back() = point;
                        break;
                    }
                }
                currentSubPath->elements.push_back(CGPathRandomAccessElement{currentSubPath->points.size() - 1, 0});
                currentSubPath->points.push_back(element->points[0]);
                break;
            }
                
            case kCGPathElementAddQuadCurveToPoint: {// 2
                currentSubPath->elements.push_back(CGPathRandomAccessElement{currentSubPath->points.size() - 1, 1});
                currentSubPath->points.push_back(QuadCurvePoint(currentSubPath->points.back(), element->points[0]));
                currentSubPath->points.push_back(QuadCurvePoint(element->points[1], element->points[0]));
                currentSubPath->points.push_back(element->points[1]);
                break;
            }
            case kCGPathElementAddCurveToPoint: { // 3
                currentSubPath->elements.push_back(CGPathRandomAccessElement{currentSubPath->points.size() - 1, 1});
                currentSubPath->points.push_back(element->points[0]);
                currentSubPath->points.push_back(element->points[1]);
                currentSubPath->points.push_back(element->points[2]);
                break;
            }
            case kCGPathElementCloseSubpath: {
                currentSubPath->unClosed = false;
                currentSubPath->close_if_needed();
                break;
            }
        }
    });
    
    // Close path if needed and there are subpaths
    if (isClosed && !subpaths.empty()) {
        // Get last subpath and close it
        CGPathRandomAccessSubpath& lastSubpath = subpaths.back();
        lastSubpath.close_if_needed();
    }
    
    size_t addedSubpathsCount = subpaths.size() - initialSubpathCount;
    return CFRangeMake(initialSubpathCount, addedSubpathsCount);
}

CGPathRef CGPathRandomAccess::new_cgpath_from_clipper(const std::vector<std::vector<My::ClipperLib::IntPoint>>& clipperPaths,
                                                      CGAffineTransform transform) const {
    
    CGAffineTransform inverseTransform;
    
    // Check if matrix is singular (determinant is 0)
    double determinant = transform.a * transform.d - transform.b * transform.c;
    if (determinant == 0) {
        // Matrix is not invertible
        printf("%s: singular matrix.", "CGAffineTransformInvert");
        inverseTransform = transform;
    } else {
        // Compute inverse matrix
        double invDet = 1.0 / determinant;
        inverseTransform.a = transform.d * invDet;
        inverseTransform.b = -transform.b * invDet;
        inverseTransform.c = -transform.c * invDet;
        inverseTransform.d = transform.a * invDet;
        inverseTransform.tx = inverseTransform.c * transform.ty - inverseTransform.d * transform.tx;
        inverseTransform.ty = inverseTransform.b * transform.tx - inverseTransform.a * transform.ty;
    }
    
    CGPathOutputFiltering outputPath = CGPathOutputFiltering();
    
    for (auto it = clipperPaths.begin(); it != clipperPaths.end(); ++it) {
        recreate_path_from_clipper(*it, transform, inverseTransform, outputPath, false);
    }
    
    // Get final path
    CGPathRef resultPath = outputPath.cg_path();
    
    return resultPath;
}

CGPathRandomAccessState CGPathRandomAccess::state_at_point(const std::vector<My::ClipperLib::IntPoint>& clipperPath,
                                                           size_t index) const {
    CGPathRandomAccessState state = CGPathRandomAccessState();
    state.subpath_index = -1;
    
    size_t path_count = clipperPath.size();
    size_t start_index = index % path_count;
    size_t next_index = ((index + 1) % path_count);
    
    My::ClipperLib::IntPoint start_point = clipperPath[start_index];
    My::ClipperLib::IntPoint next_point = clipperPath[next_index];
    
    struct InnerState {
        size_t subpath_index;
        bool is_positive_order;
        double range_begin;
        double range_end;
    };
    
    std::vector<InnerState> inner_states;
    
    
    for (const auto& value1 : start_point.Info.infos) {
        for (const auto& value2 : next_point.Info.infos) {
            size_t start_subpath_index = value1.first;
            size_t next_subpath_index = value2.first;
            double start_element_index = value1.second;
            double next_element_index = value2.second;
            if (start_subpath_index == next_subpath_index) {
                if (start_element_index != next_element_index) {
                    if (fabs(start_element_index - next_element_index) <= 1) {
                        inner_states.push_back({start_subpath_index, start_element_index <= next_element_index, start_element_index, next_element_index});
                    } else {
                        CGPathRandomAccessSubpath subpath = subpaths[start_subpath_index];
                        size_t elements_count = subpath.elements.size();
                        if ((elements_count - next_element_index) <= 1 && start_element_index < 1) {
                            inner_states.push_back({start_subpath_index, false, start_element_index + elements_count, next_element_index});
                        } else if ((elements_count - start_element_index) <= 1 && next_element_index < 1) {
                            inner_states.push_back({start_subpath_index, true, start_element_index, next_element_index + elements_count});
                        }
                    }
                } else {
                    break;
                }
            }
        }
    }
    
    if (inner_states.size() != 0) {
        InnerState target_inner_state;
        if (inner_states.size() == 1) {
            target_inner_state = inner_states.back();
        }
        InnerState previous = inner_states[0];
        target_inner_state = previous;
        for (size_t i = 1; i < inner_states.size(); ++i) {
            InnerState current = inner_states[i];
            if (fabs(previous.range_begin - previous.range_end) > fabs(current.range_begin - current.range_end)) {
                target_inner_state = current;
                previous = current;
            }
        }
        state.subpath_index = target_inner_state.subpath_index;
        state.is_positive_order = target_inner_state.is_positive_order;
        state.range_begin = target_inner_state.range_begin;
        state.range_end = target_inner_state.range_end;
    }
    
    return state;
}

void CGPathRandomAccess::recreate_path_from_clipper(const std::vector<My::ClipperLib::IntPoint>& clipperPath,
                                                    CGAffineTransform srcTransform,
                                                    CGAffineTransform dstTransform,
                                                    CGPathOutputFiltering& filtering,
                                                    bool closeSubpath) const {
    size_t index = 0;
    bool stop = false;
    for (size_t idx = 0; idx != clipperPath.size() - 1; idx++) {
        My::ClipperLib::IntPoint point = clipperPath[idx];
        stop = false;
        for (const auto& value : point.Info.infos) {
            if (value.first == -1) {
                continue;
            }
            if (stop) {
                index = idx;
                goto CONTAINUE;
            } else {
                stop = true;
                if (value.second - std::round(value.second) == 0) {
                    index = idx;
                    goto CONTAINUE;
                }
            }
        }
    }
CONTAINUE:
    CGPathRandomAccessState state = state_at_point(clipperPath, index);
    state.index = index;
    size_t previous_index;
    if (index == 0) {
        previous_index = clipperPath.size() - 1;
    } else {
        previous_index = index - 1;
    }
    CGPathRandomAccessState previous_state = state_at_point(clipperPath, previous_index);
    CGPoint location_point;
    My::ClipperLib::IntPoint int_point = clipperPath[index];
    if (state.subpath_index == -1 || int_point.Info.value().first != -1) {
        CGPoint point = CGPointMake(int_point.X, int_point.Y);
        CGPoint transformedFirstPoint = CGPointApplyAffineTransform(point, dstTransform);
        location_point = transformedFirstPoint;
    }
    filtering.commit_pending_line_point_if_needed();
    CGPathMoveToPoint(filtering.path, NULL, location_point.x, location_point.y);
    
    for (size_t idx = index + 1; idx != clipperPath.size() + index + 1; idx++) {
        CGPathRandomAccessState next_state = state_at_point(clipperPath, idx);
        next_state.index = state.index;
        size_t point_index = idx % clipperPath.size();
        My::ClipperLib::IntPoint point = clipperPath[point_index];
        bool is_end_point = idx == (clipperPath.size() + index);
        if (next_state.is_positive_order != state.is_positive_order ||
            is_end_point ||
            next_state.subpath_index == -1 ||
            next_state.subpath_index != state.subpath_index ||
            (point.Info.infos[1].first != -1 && (point.Info.infos[0].first != point.Info.infos[1].first ||
                                                 point.Info.infos[0].second != point.Info.infos[1].second))) {
            if ((state.index + 1) != idx && state.subpath_index != -1) {
                CGPoint target_point = location_point;
                if (!is_end_point) {
                    My::ClipperLib::IntPoint first_point = clipperPath[idx % clipperPath.size()];
                    CGPoint point = CGPointMake(first_point.X, first_point.Y);
                    target_point.x = dstTransform.a * point.x + dstTransform.c * point.y + dstTransform.tx;
                    target_point.y = dstTransform.b * point.x + dstTransform.d * point.y + dstTransform.ty;
                }
                CGPathRandomAccessSubpath subpath = subpaths[state.subpath_index];
                if (state.is_positive_order == false) {
                    auto flags = std::vector<bool>();
                    auto points = std::vector<CGPoint>();
                    subpath.append_range_to_path(previous_state.range_end, state.range_begin, is_end_point, true, target_point, [&flags, &points](CGPoint point) {
                        flags.push_back(false);
                        points.push_back(point);
                    }, [&flags, &points](const CGPoint * p) {
                        flags.push_back(true);
                        points.insert(points.end(), {p[0], p[1], p[2], p[3]});
                    });
                    size_t point_index = points.size() - 1;
                    for (size_t i = flags.size() - 1; i < flags.size(); i--) {
                        bool flag = flags[i];
                        if (flag) {
                            filtering.commit_pending_line_point_if_needed();
                            CGPathAddCurveToPoint(filtering.path, NULL,
                                                  points[point_index - 1].x,
                                                  points[point_index - 1].y,
                                                  points[point_index - 2].x,
                                                  points[point_index - 2].y,
                                                  points[point_index - 3].x,
                                                  points[point_index - 3].y);
                            point_index -= 4;
                        } else {
                            CGPoint point = points[point_index];
                            filtering.add_line_to_point(point.x, point.y, srcTransform);
                            point_index -= 1;
                        }
                        
                    }
                } else {
                    subpath.append_range_to_path(state.range_begin, previous_state.range_end, is_end_point, false, target_point, ^(CGPoint point) {
                        filtering.add_line_to_point(point.x, point.y, srcTransform);
                    }, ^(const CGPoint *points) {
                        filtering.commit_pending_line_point_if_needed();
                        CGPathAddCurveToPoint(filtering.path, NULL, points[1].x, points[1].y, points[2].x, points[2].y, points[3].x, points[3].y);
                    });
                }
            } else {
                if (!is_end_point) {
                    My::ClipperLib::IntPoint current_point = clipperPath[idx % clipperPath.size()];
                    CGPoint point = CGPointMake(current_point.X, current_point.Y);
                    CGPoint transformedFirstPoint = CGPointApplyAffineTransform(point, dstTransform);
                    filtering.add_line_to_point(transformedFirstPoint.x, transformedFirstPoint.y, srcTransform);
                }
            }
            next_state.index = idx;
            state = next_state;
        }
        previous_state = next_state;
    }
    if (!closeSubpath) {
        filtering.commit_pending_line_point_if_needed();
        CGPathCloseSubpath(filtering.path);
    }
}
