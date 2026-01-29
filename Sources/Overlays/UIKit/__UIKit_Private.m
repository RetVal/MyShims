//
//  __UIKit_Private.h
//  MyShims
//

#import "__UIKit_Private.h"
#import "MyGetSelector.h"
#import "MyLazyFunctionLoader.h"
#import <objc/runtime.h>
#import <objc/message.h>
#import "UIScrollView+DelegateProxy.h"
#import "NSObject+My.h"

#if TARGET_OS_SIMULATOR

void * __MyShims_preload_UIKit_AnimationDragCoefficient(void) {
    static void *kAnimationDragCoefficient = NULL;
    MY_LOAD_FUNCTION(UIKitCore, UIAnimationDragCoefficient, &kAnimationDragCoefficient);
    if (kAnimationDragCoefficient == NULL) {
        MY_LOAD_FUNCTION(UIKit, UIAnimationDragCoefficient, &kAnimationDragCoefficient);
    }
    return kAnimationDragCoefficient;
}

float __MyUIAnimationDragCoefficient(void) {
    typedef float UIAnimationDragCoefficient(void);
    UIAnimationDragCoefficient *kAnimationDragCoefficient = (UIAnimationDragCoefficient *)__MyShims_preload_UIKit_AnimationDragCoefficient();
    
    if (kAnimationDragCoefficient != NULL) {
        return kAnimationDragCoefficient();
    }
    
    return 1;
}
#endif

#pragma mark - UIResponder - Private

@implementation UIResponder (MyPrivate)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        [self my_swizzleInstanceMethod:MY_GET_SELECTOR(_, did, Change, To, First, Responder, :) with:@selector(my__didChangeToFirstResponder:)];
    });
}

- (UIResponder *)my_firstResponder {
    typedef UIResponder *(*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(first, Responder);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return nil;
}

- (void)my__didChangeToFirstResponder:(UIResponder *_Nullable)responder {
    [self my__didChangeToFirstResponder:responder];
}

@end

#pragma mark - UIView - Private

@interface UIView (MyPrivate_Internal)

- (instancetype)init_myShims_withLayer:(CALayer *)layer __attribute__((objc_method_family(init)));

@end

BOOL MyShouldApplyIOS18Dot3NoLayoutInvalidationFix(void) {
    if (@available(iOS 18.0, *)) {
        static BOOL shouldApply = false;
        
        static dispatch_once_t onceToken1;
        dispatch_once(&onceToken1, ^{
            NSOperatingSystemVersion targetVersion = {18, 3, 0};
            NSOperatingSystemVersion nextVersion = {18, 4, 0};
            NSProcessInfo *processInfo = [NSProcessInfo processInfo];
            BOOL isAtLeast183 = [processInfo isOperatingSystemAtLeastVersion:targetVersion];
            BOOL isLessThan184 = ![processInfo isOperatingSystemAtLeastVersion:nextVersion];
            SEL shouldSetNeedsLayoutSelector = MY_GET_SELECTOR(invalidating, Intrinsic, Content, Size, Also, Invalidates, Superview);
            BOOL isAppSupportUILoaded = [UIView instancesRespondToSelector: shouldSetNeedsLayoutSelector];
            shouldApply = isAtLeast183 && isLessThan184 && isAppSupportUILoaded;
        });
        
        return shouldApply;
    }
    return NO;
}

void MyIOS18Dot3NoLayoutInvalidationFixPlatformViewHostCallSuperIntrinsicContentSizeDidChangeForChild(UIView * self, Class superclass, UIView * childView) {
    if (MyShouldApplyIOS18Dot3NoLayoutInvalidationFix()) {
        static SEL shouldSetNeedsLayoutSelector;
        static dispatch_once_t onceToken1;
        dispatch_once(&onceToken1, ^{
            // The name of the selector is too long. Rename it into shouldSetNeedsLayout
            shouldSetNeedsLayoutSelector = MY_GET_SELECTOR(invalidating, Intrinsic, Content, Size, Also, Invalidates, Superview);
        });

        typedef BOOL ShouldSetNeedsLayout (id, SEL);
        ShouldSetNeedsLayout * shouldSetNeedsLayout = (ShouldSetNeedsLayout *)&objc_msgSend;
        if (shouldSetNeedsLayout(childView, shouldSetNeedsLayoutSelector)) {
            [self invalidateIntrinsicContentSize];
            [self setNeedsLayout];
        }
    } else {
        static SEL _cmd;
        static dispatch_once_t onceToken2;
        dispatch_once(&onceToken2, ^{
            _cmd = MY_GET_SELECTOR(_intrinsic, Content, Size, Invalidated, For, Child, View, :);
        });
        
        struct objc_super super_info = {
            .receiver = self,
            .super_class = superclass,
        };
        typedef void SuperFunc (struct objc_super *, SEL, UIView *);
        SuperFunc * superFunc = (SuperFunc *)&objc_msgSendSuper;
        superFunc(&super_info, _cmd, childView);
    }
}

@implementation UIView (MyPrivate)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL sel_myShims_geometryChanges_forAncestor = MY_GET_SELECTOR(_, geometry, Changes, :, for, Ancestor, :);
        [self my_swizzleInstanceMethod:sel_myShims_geometryChanges_forAncestor with:@selector(_myShims_geometryChanges:forAncestor:)];
        
        SEL sel_myShims_geometryChanged_forAncestor = MY_GET_SELECTOR(_, geometry, Changed, :, for, Ancestor, :);
        [self my_swizzleInstanceMethod:sel_myShims_geometryChanged_forAncestor with:@selector(_myShims_geometryChanged:forAncestor:)];
        
        SEL selLayoutHeightDependsOnWidth = MY_GET_SELECTOR(_, layout, Height, DependsOn, Width);
        [self my_swizzleInstanceMethod:selLayoutHeightDependsOnWidth with:@selector(my__layoutHeightDependsOnWidth)];
        
        SEL selAxesForDerivingIntrinsicContentSizeFromLayoutSize = MY_GET_SELECTOR(_, axes, For, Deriving, Intrinsic, Content, Size, From, Layout, Size);
        [self my_swizzleInstanceMethod:selAxesForDerivingIntrinsicContentSizeFromLayoutSize with:@selector(my__axesForDerivingIntrinsicContentSizeFromLayoutSize)];
        
        SEL selBaselineOffsetsAtSize = MY_GET_SELECTOR(_, baseline, Offsets, At, Size, :);
        [self my_swizzleInstanceMethod:selBaselineOffsetsAtSize with:@selector(my__baselineOffsetsAtSize:)];
        
        SEL selForwardingTarget = MY_GET_SELECTOR(_, forwarding, Target);
        [self my_swizzleInstanceMethod:selForwardingTarget with:@selector(my__forwardingTarget)];
        
        SEL selIntrinsicContentSizeInvalidatedForChildView = MY_GET_SELECTOR(_intrinsic, Content, Size, Invalidated, For, Child, View, :);
        [self my_swizzleInstanceMethod:selIntrinsicContentSizeInvalidatedForChildView with:@selector(my__intrinsicContentSizeInvalidatedForChildView:)];
        
        SEL selConstraintsDidChangeInEngine = MY_GET_SELECTOR(constraints, Did, Change, In, Engine, :);
        [self my_swizzleInstanceMethod:selConstraintsDidChangeInEngine with:@selector(my_constraintsDidChangeInEngine:)];
        
        SEL selTraitCollectionForChildEnvironment = MY_GET_SELECTOR(_, trait, Collection, For, Child, Environment, :);
        [self my_swizzleInstanceMethod:selTraitCollectionForChildEnvironment with:@selector(my__traitCollectionForChildEnvironment:)];
        
        SEL initWithLayer = MY_GET_SELECTOR(_, init, With, Layer, :);
        [self my_swizzleInstanceMethod:initWithLayer with:@selector(init_myShims_withLayer:)];
    });
}

/// a message proxy for my_geometryChanges:forAncestor:
- (void)_myShims_geometryChanges:(NSDictionary *)changesInfo forAncestor:(UIView *)ancestorView {
    // call original method first
    [self _myShims_geometryChanges:changesInfo forAncestor:ancestorView];
    [self my_geometryChanges:changesInfo forAncestor:ancestorView];
}

- (void)my_geometryChanges:(NSDictionary *)changesInfo forAncestor:(UIView *)ancestorView {
    // empty
}

/// a message proxy for my_geometryChanged:forAncestor:
- (void)_myShims_geometryChanged:(void *)changedInfo forAncestor:(UIView *)ancestorView {
    // call original method first
    [self _myShims_geometryChanged:changedInfo forAncestor:ancestorView];
    [self my_geometryChanged:changedInfo forAncestor:ancestorView];
}

- (void)my_geometryChanged:(void *)changedInfo forAncestor:(UIView *)ancestorView {
    // empty
}

- (MyUIKitBaselineOffset)my__baselineOffsetsAtSize:(CGSize)size {
    return [self my__baselineOffsetsAtSize:size];
}

- (BOOL)my__layoutHeightDependsOnWidth {
    return [self my__layoutHeightDependsOnWidth];
}

- (int)my__axesForDerivingIntrinsicContentSizeFromLayoutSize {
    return [self my__axesForDerivingIntrinsicContentSizeFromLayoutSize];
}

- (_MyTSHostingViewInvocationTarget *)my__forwardingTarget {
    return [self my__forwardingTarget];
}

+ (BOOL)my__isInAnimationBlock {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_isIn, Animation, Block);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        Method method = class_getClassMethod(self, selector);
        IMP impl = method_getImplementation(method);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)my__invalidateSubviewCache {
    typedef UIView *(*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, invalidate, Subview, Cache);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector);
    }
}

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wobjc-designated-initializers"

+ (__kindof UIView *)my_viewWithLayer:(CALayer *)layer {
    return [[self alloc] init_myShims_withLayer: layer];
}

#pragma clang diagnostic pop

/// ` __attribute__((objc_method_family(init)))` was mentioned previously
/// in the `\@interface` declaration.
- (instancetype)init_myShims_withLayer:(CALayer *)layer {
    self = [self init_myShims_withLayer: layer];
    return self;
}

- (void)my__registerForGeometryChanges {
    typedef void (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, register, For, Geometry, Changes);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
}

- (void)my__unregisterForGeometryChanges {
    typedef void (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, unregister, For, Geometry, Changes);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
}

- (UITraitCollection * _Nullable)my__traitCollectionForChildEnvironment:(id<UITraitEnvironment>)traitEnvironment {
    return [self my__traitCollectionForChildEnvironment:traitEnvironment];
}

- (void)my__noteTraitsDidChangeRecursively {
    typedef void (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, note, Traits, Did, Change, Recursively);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
}

- (void)my__processDidChangeRecursivelyFromOldTraits:(UITraitCollection *)oldTraits toCurrentTraits:(UITraitCollection *)currentTraits forceNotification:(BOOL)forceNotification
{
    typedef void (*Func)(id, SEL, UITraitCollection *, UITraitCollection *, BOOL);
    SEL selector = MY_GET_SELECTOR(_, process, Did, Change, Recursively, From, Old, Traits, :, to, Current, Traits, :, force, Notification, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, oldTraits, currentTraits, forceNotification);
    }
}

- (void)my_constraintsDidChangeInEngine:(NSObject *)engine {
    [self my_constraintsDidChangeInEngine:engine];
}

- (void)my__intrinsicContentSizeInvalidatedForChildView:(UIView *)childView {
    [self my__intrinsicContentSizeInvalidatedForChildView:childView];
}

- (BOOL)my_respondsToAncestorHasInvertFilterApplied {
    SEL selector = MY_GET_SELECTOR(_ancestor, Has, Invert, Filter, Applied);
    return [self respondsToSelector:selector];
}

- (BOOL)my_ancestorHasInvertFilterApplied {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_ancestor, Has, Invert, Filter, Applied);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (UIViewController *)my__viewControllerForAncestor {
    typedef UIViewController *(*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_view, Controller, For, Ancestor);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return nil;
}

- (void)my_setFocusInteractionEnabled:(BOOL)value {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(set, Focus, Interaction, Enabled, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, value);
    }
}

@end

@implementation UIViewController (MyPrivate)

+ (UIViewController *_Nullable)my_viewControllerForView:(UIView *)view {
    typedef UIViewController *(*Func)(id, SEL, UIView *);
    SEL selector = MY_GET_SELECTOR(view, Controller, For, View, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        Method method = class_getClassMethod(self, selector);
        IMP impl = method_getImplementation(method);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, view);
    }
    return nil;
}

- (int)my__appearState
{
    typedef int(*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, appear, State);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return 0;
}

@end

@implementation UIAlertController (MyPrivate)

- (void)my_setActions:(NSArray<UIAlertAction *> *)actions {
    typedef void (*Func)(id, SEL, NSArray<UIAlertAction *> *);
    SEL selector = MY_GET_SELECTOR(_, set, Actions, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, actions);
    }
}

@end

@implementation UIApplication (MyPrivate)

- (void)my__performBlockAfterCATransactionCommits:(void (^)(void))block {
    typedef void (*Func)(id, SEL, void (^)(void));
    SEL selector = MY_GET_SELECTOR(_, perform, Block, After, CA, Transaction, Commits, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, block);
    }
}

+ (UIContentSizeCategory)my__defaultContentSizeCategory {
    typedef UIContentSizeCategory (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, default, ContentSize, Category, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return nil;
}

@end


@implementation _MyHitTestContext
- (instancetype)initWithPoint:(CGPoint)point radius:(CGFloat)radius
{
    self = [super init];
    if (self) {
        _point = point;
        _radius = radius;
    }
    return self;
}
@end

@implementation UIView (MyShims)

static _MyHitTestContext * _currentHitTestContext;

+ (_MyHitTestContext *)_myShims_currentHitTestContext
{
    return _currentHitTestContext;
}

+ (void)_myShims_setCurrentHitTestContext:(_MyHitTestContext *)currentHitTestContext
{
    _currentHitTestContext = currentHitTestContext;
}

- (UIView * _Nullable)_myShims_hitTestWithContext:(_MyHitTestContext *)context {
    return nil;
}

- (void)my_insertRenderedSubview:(UIView *)subview atIndex:(NSInteger)index {
    [self insertSubview:subview atIndex:index];
}

@end

@implementation UITraitCollection (MyPrivate)

static NSString *const UITraitNameMyEnvironment = @"com.My.UITraitNameMyEnvironment";

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        {
            SEL selector = MY_GET_SELECTOR(_, trait, Collection, With, Value, :, for, Trait, Named, :);
            [self my_swizzleClassMethod:selector with:@selector(my__traitCollectionWithValue:forTraitNamed:)];
        }
        {
            SEL selector = MY_GET_SELECTOR(_, value, For, Trait, Named, :);
            [self my_swizzleInstanceMethod:selector with:@selector(my__valueForTraitNamed:)];
        }
    });
}

- (id)my__environmentWrapper {
    return [self my__valueForTraitNamed:UITraitNameMyEnvironment];
}

+ (__kindof UITraitCollection *)my__traitCollectionWithValue:(id)value forTraitNamed:(NSString *)name {
    return [self my__traitCollectionWithValue:value forTraitNamed:name];
}

- (id _Nullable)my__valueForTraitNamed:(NSString *)name {
    return [self my__valueForTraitNamed:name];
}

+ (__kindof UITraitCollection *)my__traitCollectionWithEnvironmentWrapper:(id)environmentWrapper {
    return [UITraitCollection my__traitCollectionWithValue:environmentWrapper forTraitNamed:UITraitNameMyEnvironment];
}

@end

@interface MyDefaultUIFieldEditor :NSObject<MyFieldEditor>

@end

@implementation MyDefaultUIFieldEditor
@synthesize selectionRange = _selectionRange;

- (void)setSelection:(NSRange)selectionRange {
    
}

- (void)setAttributedMarkedText:(NSAttributedString *_Nullable)attributedMarkedText selectedRange:(NSRange)selectedRange {
    
}

- (void)setAttributedText:(NSAttributedString *_Nullable)attributedText andSetCaretSelectionAfterText:(BOOL)caretSlection {
    
}

@end

@implementation UITextField (MyPrivate)

- (id<MyFieldEditor>)my__fieldEditor {
    typedef id<MyFieldEditor> (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, field, Editor);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    id<MyFieldEditor> editor = nil;
    if (func != nil) {
        editor = func(self, selector);
    }
    if (editor == nil) {
        return [[MyDefaultUIFieldEditor alloc] init];
    }
    return editor;
}

- (void)set_myShims__fieldEditor:(id<MyFieldEditor>)fieldEditor {
    typedef void (*Func)(id, SEL, id<MyFieldEditor>);
    SEL selector = MY_GET_SELECTOR(_, set, Field, Editor);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, fieldEditor);
    }
}

@end

static const void *UIScrollViewSkipsAdjustmentIfScrollingFlag = &UIScrollViewSkipsAdjustmentIfScrollingFlag;

@implementation UIScrollView (MyPrivate)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL sel_myShims_adjustedContentOffsetForContentOffset = MY_GET_SELECTOR(_adjusted, Content, Offset, For, Content, Offset:);
        if ([self instancesRespondToSelector:sel_myShims_adjustedContentOffsetForContentOffset]) {
            [self my_swizzleInstanceMethod:sel_myShims_adjustedContentOffsetForContentOffset with:@selector(my_adjustedContentOffsetForContentOffset:)];
        }
        [self my_swizzleInstanceMethod:@selector(initWithFrame:) with:@selector(my_initWithFrame:)];
    });
}

- (BOOL)skipsAdjustmentIfScrolling {
    return [objc_getAssociatedObject(self, UIScrollViewSkipsAdjustmentIfScrollingFlag) boolValue];
}

- (void)setSkipsAdjustmentIfScrolling:(BOOL)skipsAdjustmentIfScrolling {
    NSNumber *obj = [NSNumber numberWithBool:skipsAdjustmentIfScrolling];
    objc_setAssociatedObject(self, UIScrollViewSkipsAdjustmentIfScrollingFlag, obj, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (BOOL)my__isAnimatingScroll {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, is, Animating, Scroll);
    
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (BOOL)my_respondsToUpdateScrollAnimationForChangedTargetOffset {
    SEL selector = MY_GET_SELECTOR(_, update, Scroll, Animation, For, Changed, Target, Offset, :);
    return [self respondsToSelector:selector];
}

- (void)my__updateScrollAnimationForChangedTargetOffset:(CGPoint)targetOffset {
    typedef void (*Func)(id, SEL, CGPoint);
    SEL selector = MY_GET_SELECTOR(_, update, Scroll, Animation, For, Changed, Target, Offset, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, targetOffset);
    }
}

- (void)my__setAutomaticContentOffsetAdjustmentEnabled:(BOOL)enabled {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(_, set, Automatic, Content, Offset, Adjustment, Enabled, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, enabled);
    }
}

- (BOOL)respondsToSelectorSkipsContentOffsetAdjustmentsIfScrollingFlag {
    SEL selector = MY_GET_SELECTOR(_, set, Skips, Content, Offset, Adjustments, IfScrolling, :);
    return [self respondsToSelector:selector];
}

- (void)my__setSkipsContentOffsetAdjustmentsIfScrolling:(BOOL)skip {
    typedef void (*Func)(id, SEL, BOOL);
    SEL selector = MY_GET_SELECTOR(_, set, Skips, Content, Offset, Adjustments, IfScrolling, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        func(self, selector, skip);
    }
}

- (CGPoint)my_adjustedContentOffsetForContentOffset:(CGPoint)contentOffset {
    if ([self skipsAdjustmentIfScrolling]) {
        return contentOffset;
    }
    return [self my_adjustedContentOffsetForContentOffset:contentOffset];
}

@end

@implementation UIGestureRecognizer (MyPrivate)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL sel_hoverEntered_withEvent = MY_GET_SELECTOR(_, hover, Entered, :, with, Event, :);

        if ([self instancesRespondToSelector:sel_hoverEntered_withEvent]) {
            [self my_swizzleInstanceMethod:sel_hoverEntered_withEvent with:@selector(_myShims_hoverEntered:withEvent:)];
        }
        
        SEL sel_hoverMoved_withEvent = MY_GET_SELECTOR(_, hover, Moved, :, with, Event, :);
        
        if ([self instancesRespondToSelector:sel_hoverMoved_withEvent]) {
            [self my_swizzleInstanceMethod:sel_hoverMoved_withEvent with:@selector(_myShims_hoverMoved:withEvent:)];
        }
        
        SEL sel_hoverExited_withEvent = MY_GET_SELECTOR(_, hover, Exited, :, with, Event, :);
        
        if ([self instancesRespondToSelector:sel_hoverExited_withEvent]) {
            [self my_swizzleInstanceMethod:sel_hoverExited_withEvent with:@selector(_myShims_hoverExited:withEvent:)];
        }
        
        SEL sel_hoverCancelled_withEvent = MY_GET_SELECTOR(_, hover, Cancelled, :, with, Event, :);
        
        if ([self instancesRespondToSelector:sel_hoverCancelled_withEvent]) {
            [self my_swizzleInstanceMethod:sel_hoverCancelled_withEvent with:@selector(_myShims_hoverCancelled:withEvent:)];
        }
        
        SEL sel_transformChangedWithEvent = MY_GET_SELECTOR(_, transform, Changed, With, Event, :);
        
        if ([self instancesRespondToSelector:sel_transformChangedWithEvent]) {
            [self my_swizzleInstanceMethod:sel_transformChangedWithEvent with:@selector(_myShims_transformChangedWithEvent:)];
        }
        
#if DEBUG
        SEL sel_updateGestureForActiveEvents = MY_GET_SELECTOR(_, update, Gesture, For, Active, Events);
        
        if ([self instancesRespondToSelector: sel_updateGestureForActiveEvents]) {
            [self my_swizzleInstanceMethod: sel_updateGestureForActiveEvents with:@selector(_myShims__updateGestureForActiveEvents)];
        }
        
        SEL sel_updateForActiveEvents = MY_GET_SELECTOR(_, update, For, Active, Events);
        
        if ([self instancesRespondToSelector: sel_updateForActiveEvents]) {
            [self my_swizzleInstanceMethod: sel_updateForActiveEvents with:@selector(_myShims__updateForActiveEvents)];
        }
#endif
        
        SEL self__isGestureType = MY_GET_SELECTOR(_, is, Gesture, Type, :);
        if ([UIGestureRecognizer instancesRespondToSelector: self__isGestureType]) {
            [self my_swizzleInstanceMethod: self__isGestureType with:@selector(_myShims__isGestureType:)];
        }
        
    });
}

/// a message proxy of my_hoverEntered:withEvent:
- (void)_myShims_hoverEntered:(id)touches withEvent:(id)event {
    [self _myShims_hoverEntered:touches withEvent:event];
    [self my_hoverEntered:touches withEvent:event];
}

- (void)my_hoverEntered:(id)touches withEvent:(id)event {
    /// a callback for My
}

/// a message proxy of my_hoverMoved:withEvent:
- (void)_myShims_hoverMoved:(id)touches withEvent:(id)event {
    [self _myShims_hoverMoved:touches withEvent:event];
    [self my_hoverMoved:touches withEvent:event];
}

- (void)my_hoverMoved:(id)touches withEvent:(id)event {
    /// a callback for My
}

/// a message proxy of _myShims_hoverExited:withEvent:
- (void)_myShims_hoverExited:(id)touches withEvent:(id)event {
    [self _myShims_hoverExited:touches withEvent:event];
    [self my_hoverExited:touches withEvent:event];
}

- (void)my_hoverExited:(id)touches withEvent:(id)event {
    /// a callback for My
}

/// a message proxy of _myShims_hoverCancelled:withEvent:
- (void)_myShims_hoverCancelled:(id)touches withEvent:(id)event {
    [self _myShims_hoverCancelled:touches withEvent:event];
    [self my_hoverCancelled:touches withEvent:event];
}


- (void)my_hoverCancelled:(id)touches withEvent:(id)event {
    /// a callback for My
}

/// a message proxy of _myShims_transformChangedWithEvent:
- (void)_myShims_transformChangedWithEvent:(UIEvent *)event {
    [self _myShims_transformChangedWithEvent:event];
    [self my_transformChangedWithEvent:event];
}

- (void)my_transformChangedWithEvent:(UIEvent *)event {
    /// a callback for My
}

- (void)_myShims__updateGestureForActiveEvents {
    if (self) {
        [self _myShims__updateForActiveEvents];
    }
    [self _myShims__updateGestureForActiveEvents];
}

- (void)_myShims__updateForActiveEvents {
    static BOOL shouldForward = NO;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        shouldForward = [self respondsToSelector: MY_GET_SELECTOR(_, update, For, Active, Events)];
    });
    if (shouldForward) {
        [self _myShims__updateForActiveEvents];
    }
}

- (BOOL)_myShims__isGestureType:(NSInteger)type
{
    return [self _myShims__isGestureType: type];
}

@end

@implementation UIWindow (MyPrivate)

- (BOOL)my__accessibilityInvertColorsIsDarkWindow {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, accessibility, Invert, Colors, Is, Dark, Window);
    
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (BOOL)my__accessibilityInvertColorsSupportsDarkWindowInvert {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, accessibility, Invert, Colors, Supports, Dark, Window, Invert);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

@end

// Weak stub
__attribute__((weak))
BOOL MyIsGestureContainerEnabled(void) {
    return NO;
}

FOUNDATION_EXPORT
BOOL __MyAddSubview(UIView *subview, UIView *containerView, unsigned index) {
    @autoreleasepool {
        CALayer *containerLayer = [containerView layer];
        NSArray *containerSublayers = [containerLayer sublayers];
        unsigned containerSublayersCount = (unsigned)containerSublayers.count;
        CALayer *subviewLayer = subview.layer;

        if (containerSublayersCount <= index || containerSublayers[index] != subviewLayer) {
            if ([subviewLayer superlayer] == containerLayer) {
                CALayer *layer = subviewLayer;
                if (index + 1 < containerSublayersCount) {
                    CALayer *nextLayer = containerSublayers[index + 1];
                    if (nextLayer == subviewLayer) {
                        layer = containerSublayers[index];
                        index = containerSublayersCount;
                    }
                }
                [containerLayer insertSublayer:layer atIndex:index];
                [containerView my__invalidateSubviewCache];
            } else {
                if (MyIsGestureContainerEnabled()) {
                    [containerView my_insertRenderedSubview:subview atIndex:index];
                } else {
                    [containerView insertSubview:subview atIndex:index];
                }
            }
            return YES;
        }
    }
    return NO;
}

@implementation _MyTSHostingViewInvocationTarget

- (instancetype)initWithHandler:(InvocationTargetHandler)handler {
    self.handler = handler;
    return self;
}

- (void)forwardInvocation:(NSInvocation *)invocation {
    SEL sel = [invocation selector];
    self.handler(sel);
}

- (NSMethodSignature *)methodSignatureForSelector:(SEL)sel {
    return [NSMethodSignature signatureWithObjCTypes:"v@:@"];
}

@end

UIContentSizeCategory __MyUIApplicationDefaultContentSizeCategory(void) {
    return UIApplication.my__defaultContentSizeCategory;
}

@implementation UINavigationController (MyPrivate)

- (void)my_setNavigationBarHidden:(BOOL)isHidden {
    self.navigationBarHidden = isHidden;
}

- (instancetype _Nullable)my__outermostNavigationController {
    typedef id (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, outer, most, Navigation, Controller);
    
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return nil;
}

- (void)my__updateBarsForCurrentInterfaceOrientation {
    typedef void (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, update, Bars, For, Current, Interface, Orientation);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
}

@end

@implementation UIBarButtonItem (MyPrivate)

- (BOOL)my_isSystemItem {
    typedef BOOL (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(is, System, Item);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

@end

@implementation UIFocusSystem (MyPrivate)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (@available(iOS 11, *)) {
            [self my_swizzleClassMethod:@selector(focusSystemForEnvironment:) with:@selector(my_focusSystemForEnvironment:)];
            [self my_swizzleInstanceMethod:@selector(focusedItem) with:@selector(my_focusedItem)];
            [self my_swizzleInstanceMethod:@selector(requestFocusUpdateToEnvironment:) with:@selector(my_requestFocusUpdateToEnvironment:)];
        }
    });
}

+ (UIFocusSystem *)my_focusSystemForEnvironment:(id<UIFocusEnvironment>)environment {
    return [self my_focusSystemForEnvironment:environment];
}

- (id<UIFocusItem>)my_focusedItem {
    return [self my_focusedItem];
}

- (void)my_requestFocusUpdateToEnvironment:(id<UIFocusEnvironment>)environment {
    [self my_requestFocusUpdateToEnvironment:environment];
}

@end

@implementation NSTextStorage (MyPrivate)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (@available(iOS 9, *)) {
            [self my_swizzleInstanceMethod:MY_GET_SELECTOR(_, should, Set, Original, Font, Attribute) with:@selector(my__shouldSetOriginalFontAttribute)];
        }
        if (@available(iOS 15, *)) {
            [self my_swizzleInstanceMethod:MY_GET_SELECTOR(_, set, Should, Set, Original, Font, Attribute, :) with:@selector(my__setShouldSetOriginalFontAttribute:)];
        }
    });
}

- (BOOL)my__shouldSetOriginalFontAttribute
{
    return [self my__shouldSetOriginalFontAttribute];
}

- (void)my__setShouldSetOriginalFontAttribute:(BOOL)shouldSetOriginalFontAttribute
{
    [self my__setShouldSetOriginalFontAttribute: shouldSetOriginalFontAttribute];
}

@end

@implementation NSLayoutManager (MyPrivate)
+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (@available(iOS 9, *)) {
            [self my_swizzleInstanceMethod:MY_GET_SELECTOR(allows, Original, Font, Metrics, Override) with:@selector(my_allowsOriginalFontMetricsOverride)];
            [self my_swizzleInstanceMethod:MY_GET_SELECTOR(set, Allows, Original, Font, Metrics, Override:) with:@selector(my_setAllowsOriginalFontMetricsOverride:)];
        }
    });
}

- (BOOL)my_allowsOriginalFontMetricsOverride
{
    return [self my_allowsOriginalFontMetricsOverride];
}

- (void)my_setAllowsOriginalFontMetricsOverride:(BOOL)allowsOriginalFontMetricsOverride
{
    [self my_setAllowsOriginalFontMetricsOverride: allowsOriginalFontMetricsOverride];
}

@end
