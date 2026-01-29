//
//  __QuartzCore_Private.h
//  Pods
//
//

#ifndef __QuartzCore_Private_h
#define __QuartzCore_Private_h

#import <QuartzCore/QuartzCore.h>
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT
void (*__MyCALayerMapGeometryFunctionPtr)(__unsafe_unretained CALayer * _Nullable,
                                               __unsafe_unretained CALayer *,
                                               void (*)(void *, CATransform3D const *),
                                               void (*)(void *, CATransform3D const *),
                                               void *);

FOUNDATION_EXPORT
void MyCALayerMapGeometry(__unsafe_unretained CALayer * _Nullable,
                               __unsafe_unretained CALayer *,
                               void (*)(void *, CATransform3D const *),
                               void (*)(void *, CATransform3D const *),
                               void *);


FOUNDATION_EXPORT
CGColorSpaceRef MyColorSpaceGetPerceptual(void);

FOUNDATION_EXPORT
CGColorSpaceRef MyColorSpaceSRGBExtended(void);

FOUNDATION_EXPORT
CGColorSpaceRef MyColorSpaceSRGBExtendedLinear(void);

FOUNDATION_EXPORT NSString *const MyCAContentsScalingStretch;
FOUNDATION_EXPORT NSString *const MyCAContentsScalingRepeat;

@interface CALayer (MyPrivate)

@property (copy, setter=set_myShims_contentScaling:) NSString *my_contentsScaling;
@property (assign, nullable, setter=set_myShims_contentsMultiplyColor:) CGColorRef my_contentsMultiplyColor;
@property (assign) NSInteger danceUI_displayListID;
@property (assign, setter=set_myShims_needsLayoutOnGeometryChange:) BOOL my_needsLayoutOnGeometryChange;

- (void)_myShims_setNoAnimationDelegate;

- (void)my_setAllowsGroupBlending:(BOOL)value;

- (void)my_setShadowPathIsBounds:(BOOL)value;

- (void)my_setContinuousCorners:(BOOL)value;

- (BOOL)my_continuousCorners;

@end

@interface CAGradientLayer (MyPrivate)

- (void)set_myShims_premultiplied:(BOOL)premultiplied;

- (void)set_myShims_interpolations:(nullable NSArray<NSNumber *>*)interpolations;

- (void)set_myShims_colorSpace:(CGColorSpaceRef)colorSpace;

@end

/// QuartzCore does not export `CADisplay` but we need a place to encapsulate
/// potentially used APIs.
///
@protocol MyCADisplay <NSObject>

@end

@interface CADisplayLink (MyPrivate)

- (void)my_setHighFrameReasons:(uint32_t *)reasons count:(NSInteger)count API_AVAILABLE(ios(15.0), watchos(8.0), tvos(15.0));

@property (strong, readonly) id<MyCADisplay> display;

+ (__kindof CADisplayLink * _Nullable)my_displayLinkWithDisplay:(id<MyCADisplay>)display
                                                              target:(id)target
                                                            selector:(SEL)selector NS_SWIFT_NAME(init(my_display:target:selector:));

@end

@interface _MyNoAnimationDelegate : NSObject <CALayerDelegate>

+ (id)actionForLayer:(CALayer *)layer forKey:(NSString *)key;

@end

// This is actually not a private API.
// We use this to workaround weak link issue of CAFrameRateRangeDefault symbol in Xcode 26 Beta temporary
API_AVAILABLE(ios(15.0))
CAFrameRateRange MyCAFrameRateRangeDefault(void);

NS_ASSUME_NONNULL_END

#endif /* __QuartzCore_Private_h */
