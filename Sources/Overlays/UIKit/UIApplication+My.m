//
//  UIApplication+My.m
//  MyShims
//
//

#if defined(DEBUG) || defined(DANCE_UI_INHOUSE)

#import "UIApplication+My.h"
#import "MyGetSelector.h"
#import <objc/runtime.h>

@implementation UIApplication (My)

- (void)my_startedTest:(nullable NSString *)name {
    typedef void (*Func)(id, SEL, NSString *);
    SEL selector = MY_GET_SELECTOR(start, ed, Test, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, name);
    }
}

- (void)my_finishedTest:(nullable NSString *)name {
    typedef void (*Func)(id, SEL, NSString *);
    SEL selector = MY_GET_SELECTOR(finish, ed, Test, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, name);
    }
}

- (void)my_failedTest:(nullable NSString *)name withFailure:(NSError**)failure {
    typedef void (*Func)(id, SEL, NSString *, NSError **);
    SEL selector = MY_GET_SELECTOR(_, fail, ed, Test, :, with, Failure, :);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector, name, failure);
    }
}

- (nullable NSString *)my__launchTestName {
    typedef NSString * (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, launch, Test, Name);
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

@implementation UIWindowScene (My)
- (UIUserInterfaceStyle)my__systemUserInterfaceStyle {
    typedef UIUserInterfaceStyle (*Func)(id, SEL);
    SEL selector = MY_GET_SELECTOR(_, syst, emUse, rInter, face, Style);
    Func func = nil;
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        func = (Func)impl;
    }
    if (func != nil) {
        return func(self, selector);
    }
    return UIUserInterfaceStyleLight;
}
@end

#endif
