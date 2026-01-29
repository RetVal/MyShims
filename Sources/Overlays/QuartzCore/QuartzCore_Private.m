//
//  CALayer+QuartzCore_Private.m
//  MyShims
//

#import "__QuartzCore_Private.h"
#import "MyGetSelector.h"
#import "MyLazyFunctionLoader.h"
#import <objc/runtime.h>

#import <CoreGraphics/CoreGraphics.h>
#import <CoreImage/CoreImage.h>

NSString *const MyCAContentsScalingStretch = @"stretch";
NSString *const MyCAContentsScalingRepeat = @"repeat";

NSString *const MyDisplayListIDKey = @"_myShims_displayListID";

void (*__MyCALayerMapGeometryFunctionPtr)(__unsafe_unretained CALayer * _Nullable,
                                               __unsafe_unretained CALayer *,
                                               void (*)(void *, CATransform3D const *),
                                               void (*)(void *, CATransform3D const *),
                                               void *);

FOUNDATION_EXPORT
void MyCALayerMapGeometry(__unsafe_unretained CALayer * _Nullable layer0,
                               __unsafe_unretained CALayer * layer1,
                               void (*transform0)(void *, CATransform3D const *),
                               void (*transform1)(void *, CATransform3D const *),
                               void *ctx) {
    return __MyCALayerMapGeometryFunctionPtr(layer0, layer1,
                                                  transform0, transform1, ctx);
}

FOUNDATION_EXPORT
CGColorSpaceRef MyColorSpaceGetPerceptual(void) {
    static CGColorSpaceRef colorSpace;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        colorSpace = CGColorSpaceCreateCalibratedRGB(
                                                     (CGFloat[3]){ 0.987, 
                                                                   0.982,
                                                                   0.974 },
                                                     nil,
                                                     (CGFloat[3]){ 2.2,
                                                                   2.2,
                                                                   2.2 },
                                                     (CGFloat[9]){
                                                                   1.22701,
                                                                   -0.0405802,
                                                                   -0.0763813,
                                                                   -0.5578,
                                                                   1.11226,
                                                                   -0.421482,
                                                                   0.281256,
                                                                   -0.0716767,
                                                                   1.58616 }
                                                     );
    });
    return colorSpace;
}

FOUNDATION_EXPORT
CGColorSpaceRef MyColorSpaceSRGBExtended(void) {
    static CGColorSpaceRef colorSpace;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        colorSpace = CGColorSpaceCreateWithName(kCGColorSpaceExtendedSRGB);
    });
    return colorSpace;
}

FOUNDATION_EXPORT
CGColorSpaceRef MyColorSpaceSRGBExtendedLinear(void) {
    static CGColorSpaceRef colorSpace;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        colorSpace = CGColorSpaceCreateWithName(kCGColorSpaceExtendedLinearSRGB);
    });
    return colorSpace;
}

@implementation _MyNoAnimationDelegate

+ (id)actionForLayer:(CALayer *)layer forKey:(NSString *)key {
    return [NSNull null];
}

@end

@implementation CAGradientLayer (MyPrivate)

- (void)set_myShims_premultiplied:(BOOL)premultiplied {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(set, Premul, tiplied, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CAGradientLayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, premultiplied);
    }
}

- (void)set_myShims_interpolations:(nullable NSArray<NSNumber *>*)interpolations {
    typedef void (*Func)(id, SEL, NSArray<NSNumber *>*);
    SEL selector = MY_GET_SELECTOR(set, Interpo, lations, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CAGradientLayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, interpolations);
    }
}

- (void)set_myShims_colorSpace:(CGColorSpaceRef)colorSpace {
    typedef void (*Func)(id, SEL, CGColorSpaceRef);
    SEL selector = MY_GET_SELECTOR(set, Color, Space, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CAGradientLayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, colorSpace);
    }
}

@end

@implementation CALayer (MyPrivate)

- (void)_myShims_setNoAnimationDelegate {
    self.delegate = (id<CALayerDelegate>)_MyNoAnimationDelegate.class;
}

- (NSString *)my_contentsScaling {
    typedef NSString *(*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(contents, Scaling);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return @"";
}

- (void)set_myShims_contentScaling:(NSString *)contentsScaling {
    typedef void (*Func)(id, SEL, NSString *);
    SEL selector = MY_GET_SELECTOR(set, Contents, Scaling, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, contentsScaling);
    }
}

- (nullable CGColorRef)my_contentsMultiplyColor {
    typedef CGColorRef (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(contents, MultiplyColor);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    
    if (func != nil) {
        return func(self, selector);
    }
    return nil;
}

- (void)set_myShims_contentsMultiplyColor:(nullable CGColorRef)color {
    typedef void (*Func)(id, SEL, CGColorRef);
    SEL selector = MY_GET_SELECTOR(set, Contents, MultiplyColor, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    
    if (func != nil) {
        return func(self, selector, color);
    }
}

- (void)setMy_displayListID:(NSInteger)displayListID {
    NSNumber *number = [NSNumber numberWithInteger:displayListID];
    [self setValue:number forKey:MyDisplayListIDKey];
}

- (NSInteger)danceUI_displayListID {
    NSNumber *number = [self valueForKey:MyDisplayListIDKey];
    if (number == nil) {
        return -1;
    }
    return [number integerValue];
}

- (void)my_setAllowsGroupBlending:(BOOL)value {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(set, Allows, Group, Blending, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (void)my_setShadowPathIsBounds:(BOOL)value {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(set, Shadow, Path, IsBounds, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (void)my_setContinuousCorners:(BOOL)value {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(set, Continuous, Corners, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_continuousCorners {
    typedef BOOL (*Func)(id, SEL);
    
    SEL selector = MY_GET_SELECTOR(continuous, Corners);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (BOOL)my_needsLayoutOnGeometryChange {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(needs, Layout, On, Geometry, Change);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)set_myShims_needsLayoutOnGeometryChange:(BOOL)value {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(set, Needs, Layout, On, Geometry, Change, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CALayer class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, value);
    }
}

@end

@implementation CADisplayLink (MyPrivate)
@dynamic display;

- (void)my_setHighFrameReasons:(uint32_t *)reasons count:(NSInteger)count
{
    typedef BOOL (*Func)(id, SEL, uint32_t *, NSInteger);
    SEL selector = MY_GET_SELECTOR(set, High, Frame, Reasons, :, count, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([CADisplayLink class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, reasons, count);
    }
}

+ (__kindof CADisplayLink *)my_displayLinkWithDisplay:(id<MyCADisplay>)display
                                                    target:(id)target
                                                  selector:(SEL)selector
{
    typedef CADisplayLink * (*Func)(id, SEL, id<MyCADisplay>, id, SEL);
    SEL sel = MY_GET_SELECTOR(display, Link, With, Display, :, target, :, selector, :);
    Func func = nil;
    if ([self respondsToSelector:sel]) {
        IMP impl = class_getMethodImplementation(objc_getMetaClass(class_getName([CADisplayLink class])), sel);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, sel, display, target, selector);
    }
    return nil;
}

@end

id __MyMakeFilter(NSString *name, NSDictionary *options) {
    NSString *className = [NSString stringWithFormat:@"%@%@", @"CA", @"Filter"];
    id caFilter = [NSClassFromString(className) filterWithName:name];
    [options enumerateKeysAndObjectsUsingBlock:^(NSString * _Nonnull key, id  _Nonnull value, BOOL * _Nonnull stop) {
        [caFilter setValue:value forKey:key];
    }];
    return caFilter;
}

void * __MyShims_preload_CAFrameRateRangeDefault(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_SYMBOL(UIKitCore, CAFrameRateRangeDefault, &kFunctionPtr);
    return kFunctionPtr;
}

CAFrameRateRange MyCAFrameRateRangeDefault(void) {
    CAFrameRateRange *range = (CAFrameRateRange *)__MyShims_preload_CAFrameRateRangeDefault();
    if (range == NULL) {
        return CAFrameRateRangeMake(0, 0, 0);
    }
    return *range;
}
