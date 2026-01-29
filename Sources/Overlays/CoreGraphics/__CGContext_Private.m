//
//  __CGContext_Private.m
//  MyShims
//
//

#import "__CGContext_Private.h"

CGFloat (*__MyCGContextGetAlphaFunctionPtr)(CGContextRef c);

CGBlendMode (*__MyCGContextGetBlendModeFunctionPtr)(CGContextRef c);

void (*__MyCGContextSetInterpolationQualityFunctionPtr)(CGContextRef c, CGInterpolationQuality interpolationQuality);

CGInterpolationQuality (*__MyCGContextGetInterpolationQualityFunctionPtr)(CGContextRef c);

void (*__MyCGContextSetCTMFunctionPtr)(CGContextRef c, CGAffineTransform ctm);

CGFloat MyCGContextGetAlpha(CGContextRef c) {
    return __MyCGContextGetAlphaFunctionPtr(c);
}

CGBlendMode MyCGContextGetBlendMode(CGContextRef c) {
    return __MyCGContextGetBlendModeFunctionPtr(c);
}

void MyCGContextSetInterpolationQuality(CGContextRef c, CGInterpolationQuality interpolationQuality) {
    return __MyCGContextSetInterpolationQualityFunctionPtr(c, interpolationQuality);
}

CGInterpolationQuality MyCGContextGetInterpolationQuality(CGContextRef c) {
    return __MyCGContextGetInterpolationQualityFunctionPtr(c);
}

void MyCGContextSetCTM(CGContextRef c, CGAffineTransform ctm) {
    return __MyCGContextSetCTMFunctionPtr(c, ctm);
}
