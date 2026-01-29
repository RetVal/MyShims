#include "CGPathRandomAccess.hpp"
#include <cmath>

CGPoint CGPathRandomAccessSubpath::append_range_to_path(double start,
                                                     double end,
                                                     bool includeStart,
                                                     bool includeEnd,
                                                     CGPoint lastPoint,
                                                     void (^append_point)(CGPoint),
                                                     void (^append_points)(const CGPoint*)) const {
    size_t elementsCount = elements.size();
    
    double fixed_end = end - (elementsCount <= end ? elementsCount : 0);

    // Calculate start and end indices
    size_t startIndex = static_cast<size_t>(start);
    size_t endIndex = static_cast<size_t>(fixed_end);
    
    if (fixed_end == start && start == startIndex) {
        append_sections_to_path(startIndex, endIndex, includeStart, includeEnd, 
                               append_point, append_points);
        return CGPointMake(start, startIndex);
    }
    CGPathRandomAccessElement element = elements[startIndex];
    if (fixed_end <= start || startIndex != endIndex) {
        if (!element.is_curve) {
            if (!includeEnd) {
                size_t index = (element.points_begin_index + 1) % points.size();
                append_point(points[index]);
            } else if (!includeStart) {
                append_point(lastPoint);
            }
        } else {
            CGPoint outputPoints[4];
            double t0 = start - std::floor(start);
            cubic_curve_between(&points[element.points_begin_index], t0, 1.0, outputPoints);
            if (includeEnd) {
                outputPoints[0] = lastPoint;
            }
            append_points(outputPoints);
        }
        
        size_t next_index = (startIndex + 1) % elementsCount;
        if (next_index != endIndex) {
            bool section_include_start = false;
            if (includeStart && !includeEnd) {
                section_include_start = endIndex == fixed_end;
            }
            append_sections_to_path(next_index, endIndex, section_include_start, includeEnd, append_point, append_points);
        }
        if (endIndex != fixed_end) {
            CGPathRandomAccessElement end_element = elements[endIndex];
            if (!end_element.is_curve) {
                if (includeEnd) {
                    append_point(points[end_element.points_begin_index]);
                } else if (!includeStart) {
                    append_point(lastPoint);
                }
            } else {
                CGPoint outputPoints[4];
                double t0 = end - std::floor(end);
                cubic_curve_between(&points[end_element.points_begin_index], 0, t0, outputPoints);
                if (!includeEnd) {
                    outputPoints[3] = lastPoint;
                }
                append_points(outputPoints);
            }
        }
        return lastPoint;
    } else {
        if (!element.is_curve) {
            if (!includeStart) {
                return lastPoint;
            } else {
                return CGPointMake(start, startIndex);
            }
        } else {
            CGPoint outputPoints[4];
            double t0 = start - std::floor(start);
            double t1 = end - startIndex;
            cubic_curve_between(&points[element.points_begin_index], t0, t1, outputPoints);
            if (includeEnd) {
                outputPoints[0] = lastPoint;
            } else {
                outputPoints[3] = lastPoint;
            }
            append_points(outputPoints);
            return CGPointMake(start, startIndex);
        }
    }
}

void CGPathRandomAccessSubpath::append_sections_to_path(unsigned long startIndex,
                                                      unsigned long endIndex,
                                                      bool includeStart, bool includeEnd,
                                                      void (^append_point)(CGPoint),
                                                      void (^append_points)(const CGPoint*)) const {
    // Calculate current processing index
    size_t elementsCount = elements.size();
    size_t currentIndex = startIndex % elementsCount;

    do {
        CGPathRandomAccessElement element = elements[currentIndex];
        if (element.is_curve) {
            append_points(&points[element.points_begin_index]);
        } else {
            if (includeEnd) {
                if (currentIndex != startIndex || !includeStart) {
                    append_point(points[element.points_begin_index]);
                }
            } else {
                size_t nextIndex = currentIndex + 1;
                if (!includeStart || (nextIndex % elementsCount) != endIndex) {
                    size_t point_index = elements[nextIndex % elementsCount].points_begin_index;
                    append_point(points[point_index]);
                }
            }
        }
        currentIndex +=1;
        if (currentIndex == elements.size()) {
            currentIndex = 0;
        }
    } while (currentIndex != endIndex);
}

void CGPathRandomAccessSubpath::cubic_curve_between(const CGPoint* controlPoints,
                                                   double t0, double t1,
                                                   CGPoint* outputPoints) const {
    double u0 = 1.0 - t0;
    double u1 = 1.0 - t1;
    
    CGPoint p0 = controlPoints[0];
    CGPoint p1 = controlPoints[1];
    CGPoint p2 = controlPoints[2];
    CGPoint p3 = controlPoints[3];
    
    outputPoints[0] = CGPointMake(p0.x * u0 * u0 * u0 + 3 * (p1.x * t0 * u0 * u0) + 3 * (p2.x * u0 * t0 * t0) + p3.x * t0 * t0 *t0,
                                  p0.y * u0 * u0 * u0 + 3 * (p1.y * t0 * u0 * u0) + 3 * (p2.y * u0 * t0 * t0) + p3.y * t0 * t0 *t0);
    outputPoints[1] = CGPointMake(p0.x * u1 * u0 * u0 + p1.x * t1 * u0 * u0 + 2 * (p1.x * u1 * t0 * u0) + 2 * (p2.x * t1 * t0 * u0) + p2.x * u1 * t0 * t0 + p3.x * t1 * t0 * t0,
                                  p0.y * u1 * u0 * u0 + p1.y * t1 * u0 * u0 + 2 * (p1.y * u1 * t0 * u0) + 2 * (p2.y * t1 * t0 * u0) + p2.y * u1 * t0 * t0 + p3.y * t1 * t0 * t0);
    outputPoints[2] = CGPointMake(p0.x * u1 * u1 * u0 + 2 * (p1.x * t1 * u1 * u0) + p1.x * u1 * u1 * t0 + p2.x * t1 * t1 * u0 + 2 * (p2.x * u1 * t1 * t0) + p3.x * t1 * t1 * t0,
                                  p0.y * u1 * u1 * u0 + 2 * (p1.y * t1 * u1 * u0) + p1.y * u1 * u1 * t0 + p2.y * t1 * t1 * u0 + 2 * (p2.y * u1 * t1 * t0) + p3.y * t1 * t1 * t0);
    
    outputPoints[3] = CGPointMake(p0.x * u1 * u1 * u1 + 3 * (p1.x * t1 * u1* u1) + 3 * (p2.x * t1 * t1* u1) + p3.x * t1 * t1 * t1,
                                  p0.y * u1 * u1 * u1 + 3 * (p1.y * t1 * u1* u1) + 3 * (p2.y * t1 * t1* u1) + p3.y * t1 * t1 * t1);
}

void CGPathRandomAccessSubpath::close_if_needed() {
    if (elements.size() < 2) {
        return;
    }
    size_t pointIndex = points.size() - 1;
    CGPathRandomAccessElement lastElement = elements.back();
    if (lastElement.points_begin_index == pointIndex) {
        return;
    }
    CGPoint firstPoint = points.front();
    CGPoint currentPoint = points.back();
    if (firstPoint.x == currentPoint.x && firstPoint.y == currentPoint.y) {
        return;
    }
    elements.push_back(CGPathRandomAccessElement{pointIndex, 0});
}
