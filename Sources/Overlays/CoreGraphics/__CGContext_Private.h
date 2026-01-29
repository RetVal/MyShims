//
//  __CGContext_Private.h
//  MyShims
//
//
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>
NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT CGFloat (*__MyCGContextGetAlphaFunctionPtr)(CGContextRef c);

FOUNDATION_EXPORT CGBlendMode (*__MyCGContextGetBlendModeFunctionPtr)(CGContextRef c);

FOUNDATION_EXPORT void (*__MyCGContextSetInterpolationQualityFunctionPtr)(CGContextRef c, CGInterpolationQuality interpolationQuality);

FOUNDATION_EXPORT CGInterpolationQuality (*__MyCGContextGetInterpolationQualityFunctionPtr)(CGContextRef c);

FOUNDATION_EXPORT void (*__MyCGContextSetCTMFunctionPtr)(CGContextRef c, CGAffineTransform ctm);

FOUNDATION_EXPORT CGFloat MyCGContextGetAlpha(CGContextRef c);

FOUNDATION_EXPORT CGBlendMode MyCGContextGetBlendMode(CGContextRef c);

FOUNDATION_EXPORT void MyCGContextSetInterpolationQuality(CGContextRef c, CGInterpolationQuality interpolationQuality);

FOUNDATION_EXPORT CGInterpolationQuality MyCGContextGetInterpolationQuality(CGContextRef c);

FOUNDATION_EXPORT void MyCGContextSetCTM(CGContextRef c, CGAffineTransform ctm);


NS_ASSUME_NONNULL_END
