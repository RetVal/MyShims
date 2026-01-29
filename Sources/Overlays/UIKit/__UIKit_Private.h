//
//  __UIKit_Private.h
//  
//
//

#ifndef __UIKit_Private_h
#define __UIKit_Private_h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

#if TARGET_OS_SIMULATOR

FOUNDATION_EXTERN float __MyUIAnimationDragCoefficient(void);

#else

FOUNDATION_STATIC_INLINE float __MyUIAnimationDragCoefficient(void) {
    return 1;
}

#endif

typedef struct _MyUIKitBaselineOffset {
    CGFloat firstTextBaselineOffset;
    CGFloat lastTextBaselineOffset;
} MyUIKitBaselineOffset;

#pragma mark Additions

@interface UIResponder (MyPrivate)

@property (nonatomic, readonly, nullable) UIResponder * my_firstResponder NS_SWIFT_NAME(my_firstResponder);

+ (void)my_preload;

- (void)my__didChangeToFirstResponder:(UIResponder *_Nullable)responder;

@end

@class _MyTSHostingViewInvocationTarget;

__attribute__((visibility("hidden")))
FOUNDATION_EXPORT BOOL MyShouldApplyIOS18Dot3NoLayoutInvalidationFix(void);

__attribute__((visibility("hidden")))
FOUNDATION_EXPORT void MyIOS18Dot3NoLayoutInvalidationFixPlatformViewHostCallSuperIntrinsicContentSizeDidChangeForChild(UIView * self, Class superclass, UIView * childView);

@interface UIView (MyPrivate)

+ (void)my_preload;

/// Creates a view with the given layer.
///
/// Forwards to the hooked version of `-[UIView _initWithLayer:]`.
+ (__kindof UIView *)my_viewWithLayer:(CALayer *)layer __attribute__((objc_method_family(init)));

- (void)my__invalidateSubviewCache API_AVAILABLE(ios(9));

- (void)my__registerForGeometryChanges;

- (void)my__unregisterForGeometryChanges;

- (MyUIKitBaselineOffset)my__baselineOffsetsAtSize:(CGSize)size;

- (UITraitCollection *_Nullable)my__traitCollectionForChildEnvironment:(id<UITraitEnvironment>)traitEnvironment;

- (void)my__noteTraitsDidChangeRecursively;

- (void)my__processDidChangeRecursivelyFromOldTraits:(UITraitCollection *)oldTraits toCurrentTraits:(UITraitCollection *)currentTraits forceNotification:(BOOL)forceNotification;

- (void)my_constraintsDidChangeInEngine:(NSObject *)engine;

- (void)my__intrinsicContentSizeInvalidatedForChildView:(UIView *)childView;

- (BOOL)my__layoutHeightDependsOnWidth;

- (int)my__axesForDerivingIntrinsicContentSizeFromLayoutSize;

- (BOOL)my_respondsToAncestorHasInvertFilterApplied;

- (BOOL)my_ancestorHasInvertFilterApplied;

- (_MyTSHostingViewInvocationTarget *)my__forwardingTarget;

- (UIViewController *_Nullable)my__viewControllerForAncestor;

- (void)my_setFocusInteractionEnabled:(BOOL)value;

+ (BOOL)my__isInAnimationBlock;

@end

@interface _MyHitTestContext: NSObject
@property (nonatomic, readonly) CGPoint point;
@property (nonatomic, readonly) CGFloat radius;

- (instancetype)initWithPoint:(CGPoint)point radius:(CGFloat)radius;
@end

@interface UIView (MyShims)

@property (class, nonatomic, strong, setter=_myShims_setCurrentHitTestContext:) _MyHitTestContext * _Nullable _myShims_currentHitTestContext;

- (UIView * _Nullable)_myShims_hitTestWithContext:(_MyHitTestContext *)context;

- (void)my_insertRenderedSubview:(UIView *)subview atIndex:(NSInteger)index;

@end

@interface UIViewController (MyPrivate)

@property (nonatomic, readonly) int my__appearState;

+ (UIViewController *_Nullable)my_viewControllerForView:(UIView *)view;

- (UIScrollView *_Nullable)contentScrollView;

@end

@interface UIAlertController (MyPrivate)

- (void)my_setActions:(NSArray<UIAlertAction *> *)actions;

@end

@interface UIApplication (MyPrivate)

- (void)my__performBlockAfterCATransactionCommits:(void (^)(void))block NS_SWIFT_NAME(_myShims_performBlockAfterCATransactionCommits(_:));

@end

@interface UITraitCollection (MyPrivate)

@property (strong, readonly, nonatomic, nullable) id my__environmentWrapper;

+ (void)my_preload;

+ (__kindof UITraitCollection *)my__traitCollectionWithValue:(id) value forTraitNamed:(NSString *)name NS_SWIFT_UNAVAILABLE("This method is designed for UIKit internal usage only.");

- (id _Nullable)my__valueForTraitNamed:(NSString *)name NS_SWIFT_UNAVAILABLE("This method is designed for UIKit internal usage only.");

+ (__kindof UITraitCollection *)my__traitCollectionWithEnvironmentWrapper:(id)environmentWrapper NS_SWIFT_NAME(init(my__environmentWrapper:));

@end

@protocol MyFieldEditor<NSObject>

@property (nonatomic, readonly) NSRange selectionRange;

- (void)setSelection:(NSRange)selectionRange;

- (void)setAttributedMarkedText:(NSAttributedString *_Nullable)attributedMarkedText selectedRange:(NSRange)selectedRange;

- (void)setAttributedText:(NSAttributedString *_Nullable)attributedText andSetCaretSelectionAfterText:(BOOL)caretSlection;

@end

@interface UITextField (MyPrivate)

@property (strong, nonatomic, setter=set_myShims__fieldEditor:) id<MyFieldEditor> my__fieldEditor;

@end

@interface UIScrollView (MyPrivate)

@property (nonatomic, readonly, getter=my__isAnimatingScroll) BOOL my__animatingScroll;

@property (nonatomic) BOOL skipsAdjustmentIfScrolling;

@property (readonly) BOOL respondsToSelectorSkipsContentOffsetAdjustmentsIfScrollingFlag;

+ (void)my_preload;

- (BOOL)my_respondsToUpdateScrollAnimationForChangedTargetOffset;

- (void)my__updateScrollAnimationForChangedTargetOffset:(CGPoint)targetOffset;

- (void)my__setAutomaticContentOffsetAdjustmentEnabled:(BOOL)enabled;

- (void)my__setSkipsContentOffsetAdjustmentsIfScrolling:(BOOL)skip;

@end

@interface UIGestureRecognizer (MyPrivate)

+ (void)my_preload;

- (void)my_hoverEntered:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event;

- (void)my_hoverMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event;

- (void)my_hoverExited:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event;

- (void)my_hoverCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event;

- (void)my_transformChangedWithEvent:(UIEvent *)event;

#if DEBUG
@property (nonatomic, readonly) BOOL _hasUnmetFailureRequirements API_AVAILABLE(ios(13.0));

- (void)_updateForActiveEvents  API_AVAILABLE(ios(18.0));

- (void)_myShims__updateForActiveEvents API_AVAILABLE(ios(13.0));

- (void)_myShims__updateGestureForActiveEvents API_AVAILABLE(ios(13.0));
#endif

#if DEBUG
- (BOOL)_isGestureType:(NSInteger)type API_AVAILABLE(ios(13.4));

- (BOOL)_gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer canBeCancelledByGestureRecognizer:(UIGestureRecognizer *)anotherGestureRecognizer  API_AVAILABLE(ios(18.0));

#endif

- (BOOL)_myShims__isGestureType:(NSInteger)type;

@end

@interface UIWindow (MyPrivate)

- (BOOL)my__accessibilityInvertColorsIsDarkWindow;

- (BOOL)my__accessibilityInvertColorsSupportsDarkWindowInvert;

@end

/// Returns `YES` when this function modifies the view hierarchy.
BOOL __MyAddSubview(UIView *subview, UIView *containerView, unsigned index);

typedef void (^InvocationTargetHandler) (SEL sel);

@interface _MyTSHostingViewInvocationTarget: NSProxy

@property (nonatomic, copy) InvocationTargetHandler handler;

- (instancetype)initWithHandler:(InvocationTargetHandler)handler;

- (void)forwardInvocation:(NSInvocation *)invocation;

- (NSMethodSignature *)methodSignatureForSelector:(SEL)sel;

@end

UIContentSizeCategory __MyUIApplicationDefaultContentSizeCategory(void);

@interface UIFocusSystem (MyPrivate)

+ (void)my_preload;

+ (UIFocusSystem *)my_focusSystemForEnvironment:(id<UIFocusEnvironment>)environment;

@property(nonatomic, weak, readonly, nullable) id<UIFocusItem> my_focusedItem;

- (void)my_requestFocusUpdateToEnvironment:(id<UIFocusEnvironment>)environment;

@end

NS_ASSUME_NONNULL_END

@interface UINavigationController (MyPrivate)

- (void)my_setNavigationBarHidden:(BOOL)isHidden;

- (instancetype _Nullable)my__outermostNavigationController;

- (void)my__updateBarsForCurrentInterfaceOrientation;

@end

@interface UIBarButtonItem (MyPrivate)

- (BOOL)my_isSystemItem;

@end

/// From UIFoundation
@interface NSTextStorage (MyPrivate)

@property (nonatomic, readonly) BOOL my__shouldSetOriginalFontAttribute API_AVAILABLE(ios(9));

+ (void)my_preload;

- (void)my__setShouldSetOriginalFontAttribute:(BOOL)shouldSetOriginalFontAttribute API_AVAILABLE(ios(15));
@end

/// From UIFoundation
@interface NSLayoutManager (MyPrivate)

+ (void)my_preload;

@property (nonatomic, assign, setter=my_setAllowsOriginalFontMetricsOverride:) BOOL my_allowsOriginalFontMetricsOverride API_AVAILABLE(ios(9));
@end

#endif /* __UIKit_Private_h */
