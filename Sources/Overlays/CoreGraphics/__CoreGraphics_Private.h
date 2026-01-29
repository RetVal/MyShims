//
//  __CoreGraphics_Private.h
//  
//
//

#ifndef __CoreGraphics_Private
#define __CoreGraphics_Private

#import <CoreGraphics/CoreGraphics.h>

CF_IMPLICIT_BRIDGING_ENABLED
CF_EXTERN_C_BEGIN
CF_ASSUME_NONNULL_BEGIN

typedef CF_BRIDGED_TYPE(id) CFTypeRef CGColorTransformRef;

CF_EXPORT void (*_Nonnull __MyCGColorTransformConvertColorComponentsFunctionPtr)(CGColorTransformRef colorTransform, CGColorSpaceRef colorSpace, CFIndex arg2, CGFloat * _Nullable inputComponents, CGFloat * _Nullable outputComponents);

CF_EXPORT CGColorTransformRef _Nullable (*_Nonnull __MyCGColorTransformCreateFunctionPtr)(CGColorSpaceRef colorSpace, CFIndex arg1);

CF_EXPORT void MyCGColorTransformConvertColorComponents(CGColorTransformRef colorTransform, CGColorSpaceRef colorSpace, CFIndex arg2, CGFloat * _Nullable inputComponents, CGFloat * _Nullable outputComponents);

CF_EXPORT CGColorTransformRef _Nullable MyCGColorTransformCreate(CGColorSpaceRef colorSpace, CFIndex arg1);

CF_EXPORT void MyCGContextDrawConicGradient(CGContextRef context, CGGradientRef gradient, CGPoint center, CGFloat radius);

CF_EXPORT void MyCGContextSetBaseCTM(CGContextRef context, CGAffineTransform transform);

CF_EXPORT id __MyMakeFilter(NSString *name, NSDictionary *options);

CF_ASSUME_NONNULL_END
CF_EXTERN_C_END
CF_IMPLICIT_BRIDGING_DISABLED

#endif /* __CoreGraphics_Private */
