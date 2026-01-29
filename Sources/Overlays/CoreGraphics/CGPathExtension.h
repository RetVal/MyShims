//
//  CGPathExtension.h
//  Pods
//
//

#ifndef CGPathExtension_h
#define CGPathExtension_h

#include <CoreGraphics/CoreGraphics.h>
#include <Foundation/Foundation.h>

CF_IMPLICIT_BRIDGING_ENABLED
CF_EXTERN_C_BEGIN
CF_ASSUME_NONNULL_BEGIN

CF_EXPORT
CF_REFINED_FOR_SWIFT
CGPathRef MyCGPathCreateCopyByUnioningPath(CGPathRef path, CGPathRef maskPath, BOOL evenOddFillRule);

CF_EXPORT
CF_REFINED_FOR_SWIFT
CGPathRef MyCGPathCreateCopyByIntersectingPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule);

CF_EXPORT 
CF_REFINED_FOR_SWIFT
CGPathRef MyCGPathCreateCopyBySubtractingPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule);

CF_EXPORT 
CF_REFINED_FOR_SWIFT
CGPathRef MyCGPathCreateCopyBySymmetricDifferenceOfPath(CGPathRef path, CGPathRef maskPath, bool evenOddFillRule);

CF_EXPORT 
CF_REFINED_FOR_SWIFT
CGPathRef MyCGPathCreateCopyByNormalizing(CGPathRef path, bool evenOddFillRule);

CF_ASSUME_NONNULL_END
CF_EXTERN_C_END
CF_IMPLICIT_BRIDGING_DISABLED

#endif /* CGPathExtension_h */
