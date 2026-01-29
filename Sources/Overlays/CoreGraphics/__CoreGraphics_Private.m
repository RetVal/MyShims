//
//  __CoreGraphics_Private.m
//  Pods
//

#import "__CoreGraphics_Private.h"
#import "MyLazyFunctionLoader.h"

void (*__MyCGColorTransformConvertColorComponentsFunctionPtr)(CGColorTransformRef colorTransform, CGColorSpaceRef colorSpace, CFIndex arg2, CGFloat * _Nullable inputComponents, CGFloat * _Nullable outputComponents);

CGColorTransformRef _Nullable (*__MyCGColorTransformCreateFunctionPtr)(CGColorSpaceRef colorSpace, CFIndex arg1);

CF_EXPORT void MyCGColorTransformConvertColorComponents(CGColorTransformRef colorTransform, CGColorSpaceRef colorSpace, CFIndex arg2, CGFloat * _Nullable inputComponents, CGFloat * _Nullable outputComponents) {
    return __MyCGColorTransformConvertColorComponentsFunctionPtr(colorTransform, colorSpace, arg2, inputComponents, outputComponents);
}

CF_EXPORT CGColorTransformRef _Nullable MyCGColorTransformCreate(CGColorSpaceRef colorSpace, CFIndex arg1) {
    return __MyCGColorTransformCreateFunctionPtr(colorSpace, arg1);
}


void * __MyShims_preload_DrawConicGradient(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_FUNCTION(CoreGraphics, CGContextDrawConicGradient, &kFunctionPtr);
    return kFunctionPtr;
}


CF_EXPORT void MyCGContextDrawConicGradient(CGContextRef context, CGGradientRef gradient, CGPoint center, CGFloat radius) {
    typedef void CGContextDrawConicGradient(CGContextRef context, CGGradientRef gradient, CGPoint center, CGFloat radius);
    CGContextDrawConicGradient *kFunctionPtr = (CGContextDrawConicGradient *)__MyShims_preload_DrawConicGradient();
    if (kFunctionPtr != NULL) {
        kFunctionPtr(context, gradient, center, radius);
    }
}


void * __MyShims_preload_CGContextSetBaseCTM(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_FUNCTION(CoreGraphics, CGContextSetBaseCTM, &kFunctionPtr);
    return kFunctionPtr;
}

CF_EXPORT void MyCGContextSetBaseCTM(CGContextRef context, CGAffineTransform transform) {
    typedef void CGContextSetBaseCTM(CGContextRef context, CGAffineTransform transform);
    CGContextSetBaseCTM *kFunctionPtr = (CGContextSetBaseCTM *)__MyShims_preload_CGContextSetBaseCTM();
    if (kFunctionPtr != NULL) {
        kFunctionPtr(context, transform);
    }
}
