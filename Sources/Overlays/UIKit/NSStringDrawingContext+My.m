//
//  NSStringDrawingContext+My.m
//  MyShims
//

#import <objc/runtime.h>
#import "NSStringDrawingContext+My.h"
#import "MyGetSelector.h"

@implementation NSStringDrawingContext (My)

- (void)my_setBaselineOffset:(CGFloat)my_baselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, CGFloat) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, base, line, Offset, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, my_baselineOffset);
    }
}

- (CGFloat)my_baselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static CGFloat (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        SEL selector = MY_GET_SELECTOR(base, line, Offset);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return 0.0;
}

- (void)my_setFirstBaselineOffset:(CGFloat)my_firstBaselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, CGFloat) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, first, Base, line, Offset, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, my_firstBaselineOffset);
    }
}

- (CGFloat)my_firstBaselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static CGFloat (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(first, Base, line, Offset);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    
    if (func != nil) {
        return func(self, selector);
    }
    return 0.0;
}

- (void)my_setScaledBaselineOffset:(CGFloat)my_scaledBaselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, CGFloat) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Scaled, Base, line, Offset, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, my_scaledBaselineOffset);
    }
}

- (CGFloat)my_scaledBaselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static CGFloat (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(scaled, Base, line, Offset);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return 0.0;
}

- (void)my_setScaledLineHeight:(CGFloat)my_scaledLineHeight {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, CGFloat) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Scaled, Line, Height, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, my_scaledLineHeight);
    }
}

- (CGFloat)my_scaledLineHeight {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static CGFloat (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(scaled, Line, Height);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return 0.0f;
}

- (void)my_setMaximumNumberOfLines:(NSUInteger)my_maximumNumberOfLines {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, NSUInteger) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Maximum, NumberOf, Lines, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    
    if (func != nil) {
        return func(self, selector, my_maximumNumberOfLines);
    }
}

- (NSUInteger)my_maximumNumberOfLines {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static NSUInteger (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(maximum, NumberOf, Lines);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    
    if (func != nil) {
        return func(self, selector);
    }
    return 0;
}

- (void)my_setNumberOfLineFragments:(NSUInteger)my_numberOfLineFragments {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, NSUInteger) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, numberOf, Line, Fragments, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, my_numberOfLineFragments);
    }
}

- (NSUInteger)my_numberOfLineFragments {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static NSUInteger (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(numberOf, Line, Fragments);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    
    if (func != nil) {
        return func(self, selector);
    }
    return 0;
}

- (NSUInteger)my_activeRenderers {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static NSUInteger (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(active, Renderers);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    
    if (func != nil) {
        return func(self, selector);
    }
    return 0;
}

- (void)my_setActiveRenderers:(NSUInteger)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, NSUInteger) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Active, Renderers, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_cachesLayout {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static BOOL (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(caches, Layout);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return false;
}

- (void)my_setCachesLayout:(BOOL)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, BOOL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Caches, Layout, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_wantsBaselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static BOOL (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(wants, Baseline, Offset);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)my_setWantsBaselineOffset:(BOOL)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, BOOL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Wants, Baseline, Offset, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_wantsNumberOfLineFragments {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static BOOL (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(wants, Number, Of, Line, Fragments);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)my_setWantsNumberOfLineFragments:(BOOL)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, BOOL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Wants, Number, Of, Line, Fragments, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_wantsScaledBaselineOffset {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static BOOL (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(wants, Scaled, Baseline, Offset);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)my_setWantsScaledBaselineOffset:(BOOL)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, BOOL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Wants, Scaled, Baseline, Offset, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_wantsScaledLineHeight {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static BOOL (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(wants, Scaled, Line, Height);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)my_setWantsScaledLineHeight:(BOOL)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, BOOL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Wants, Scaled, Line, Height, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (BOOL)my_wrapsForTruncationMode {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static BOOL (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(wraps, For, Truncation, Mode);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return NO;
}

- (void)my_setWrapsForTruncationMode:(BOOL)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, BOOL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Wraps, For, Truncation, Mode, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}

- (id)my_layout {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static id (*func)(id, SEL) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(la, y, ou, t);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector);
    }
    return nil;
}

- (void)my_setLayout:(id)value {
    static dispatch_once_t onceToken;
    static SEL selector = nil;
    static void (*func)(id, SEL, id) = nil;
    dispatch_once(&onceToken, ^{
        selector = MY_GET_SELECTOR(set, Lay, ou, t, :);
        if ([self respondsToSelector:selector]) {
            IMP impl = class_getMethodImplementation([self class], selector);
            func = (__typeof__(func))impl;
        }
    });
    if (func != nil) {
        return func(self, selector, value);
    }
}


@end


