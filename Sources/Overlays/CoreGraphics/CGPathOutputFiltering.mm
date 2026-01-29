//
//  CGPathOutputFiltering.mm
//  CoreGraphics
//

#include "CGPathOutputFiltering.hpp"
#include "CGUtils.hpp"

#include <CoreFoundation/CoreFoundation.h>
#include <math.h>

CGPathRef CGPathOutputFiltering::cg_path()
{
    commit_pending_line_point_if_needed();
    const CGPathRef result_path = path;
    if (result_path) {
        CFRetain(result_path);
    }
    return (CGMutablePathRef)CFAutorelease((CFTypeRef)result_path);
}

void CGPathOutputFiltering::commit_pending_line_point_if_needed()
{
    CGPoint pending_line_point = _pending_line_point;
    if (abs(pending_line_point.x) == INFINITY && abs(pending_line_point.y) == INFINITY) {
        return;
    }
    CGPathAddLineToPoint(path, nullptr, pending_line_point.x, pending_line_point.y);
    _pending_line_point = CGPointMake(INFINITY, INFINITY);
}

void CGPathOutputFiltering::add_line_to_point(double x, double y, CGAffineTransform transform)
{
    CGPoint pending_line_point = _pending_line_point;
    if (abs(pending_line_point.x) == INFINITY && abs(pending_line_point.y) == INFINITY) {
        _pending_line_point = CGPointMake(x, y);
        return;
    }
    CGPoint current_point = CGPathGetCurrentPoint(path);
    CGPoint new_point = CGPointMake(x, y);
    bool is_collinear = points_are_nearly_collinear(current_point, pending_line_point, new_point, transform);
    if (!is_collinear) {
        commit_pending_line_point_if_needed();
    }
    _pending_line_point = new_point;
}
