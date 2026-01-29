//
//  CGPathOutputFiltering.hpp
//  CoreGraphics
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

/**
 * CGPathOutputFiltering Structure
 * Used to manage CGPath output filtering and path construction
 */
class CGPathOutputFiltering {
public:
    /**
     * Get the current CGPathRef path
     * @return Reference to the current path
     */
    CGPathRef cg_path();

    /**
     * Commit the pending line point if needed
     */
    void commit_pending_line_point_if_needed();

    /**
     * Add a line to the specified point
     * @param x The x-coordinate of the target point
     * @param y The y-coordinate of the target point
     * @param transform Transformation matrix applied to the coordinates
     */
    void add_line_to_point(double x, double y, CGAffineTransform transform);
    
    CGMutablePathRef path;
    
    CGPathOutputFiltering() {
        path = CGPathCreateMutable();
        _pending_line_point = CGPointMake(INFINITY, INFINITY);
    }
    
private:
    CGPoint _pending_line_point;
};
