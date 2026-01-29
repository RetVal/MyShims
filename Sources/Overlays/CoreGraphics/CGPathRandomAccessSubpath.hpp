#ifndef CGPathRandomAccessSubpath_hpp
#define CGPathRandomAccessSubpath_hpp

#include <CoreGraphics/CoreGraphics.h>
#include <vector>
#include <functional>
#include "CGPathRandomAccessElement.hpp"

struct CGPathRandomAccessSubpath {
    std::vector<CGPathRandomAccessElement> elements;
    std::vector<CGPoint> points;
    bool unClosed = false;
    
    // Append path points to path by proportional range
    CGPoint append_range_to_path(double start, double end,
                            bool includeStart, bool includeEnd,
                            CGPoint lastPoint,
                            void (^moveToBlock)(CGPoint),
                            void (^addLineToBlock)(const CGPoint*)) const;
    
    // Append path points to path by index range
    void append_sections_to_path(unsigned long startIndex,
                              unsigned long endIndex,
                              bool includeStart, bool includeEnd,
                              void (^moveToBlock)(CGPoint),
                              void (^addLineToBlock)(const CGPoint*)) const;
    
    // Compute two points on a cubic Bezier curve
    void cubic_curve_between(const CGPoint* controlPoints,
                           double t0, double t1,
                           CGPoint* outputPoints) const;
    
    // Close path if needed
    void close_if_needed();
};

#endif /* CGPathRandomAccessSubpath_hpp */
