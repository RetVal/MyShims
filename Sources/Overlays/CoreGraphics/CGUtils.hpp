//
//  CGUtils.hpp
//  CoreGraphics
//

#ifndef CGUtils_hpp
#define CGUtils_hpp

#import <CoreGraphics/CoreGraphics.h>

CG_PURE
bool points_are_nearly_collinear(CGPoint, CGPoint, CGPoint, CGAffineTransform);

#endif /* CGUtils_hpp */
