//
//  CGUtils.cpp
//  CoreGraphics
//

#include "CGUtils.hpp"

bool points_are_nearly_collinear(CGPoint p1, CGPoint p2, CGPoint p3, CGAffineTransform transform) {
    CGPoint transformed_p1 = CGPointApplyAffineTransform(p1, transform);
    CGPoint transformed_p2 = CGPointApplyAffineTransform(p2, transform);
    CGPoint transformed_p3 = CGPointApplyAffineTransform(p3, transform);

    uint64_t x1 =  int64_t(transformed_p1.x);
    uint64_t y1 =  int64_t(transformed_p1.y);
    uint64_t x2 =  int64_t(transformed_p2.x);
    uint64_t y2 =  int64_t(transformed_p2.y);
    uint64_t x3 =  int64_t(transformed_p3.x);
    uint64_t y3 =  int64_t(transformed_p3.y);

    return (y1-y2) * (x2-x3) == (y2-y3) * (x1-x2);
}
