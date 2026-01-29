//
//  UIAccessibility_Private.m
//  MyShims
//

#import <Foundation/Foundation.h>
#import "UIAccessibility_Private.h"
#import "MyGetSelector.h"
#import <objc/runtime.h>
#import <objc/message.h>


#pragma mark _accessibilityUserDefinedLinkedUIElements
typedef NSArray *NSObjectUserDefinedLinkedUIElements(id, SEL);
static NSObjectUserDefinedLinkedUIElements *_kNSObjectUserDefinedLinkedUIElements = nil;
static NSArray *_danceUI_NSObjectUserDefinedLinkedUIElements(id, SEL);

#pragma mark _accessibilityScrollToVisible
typedef BOOL NSObjectScrollToVisible(id, SEL);
static NSObjectScrollToVisible *_kNSObjectScrollToVisible = nil;
static BOOL _danceUI_NSObjectScrollToVisible(id, SEL);

#pragma mark _accessibilityRoleDescription
typedef NSString *NSObjectRoleDescription(id, SEL);
static NSObjectRoleDescription *_kNSObjectRoleDescription = nil;
static NSString *_danceUI_NSObjectRoleDescription(id, SEL);

typedef CGFloat NSObjectCGFloatValue(id, SEL);
#pragma mark _accessibilityMaxValue
static NSObjectCGFloatValue *_kNSObjectMaxValue = nil;
static CGFloat _danceUI_NSObjectMaxValue(id, SEL);

#pragma mark _accessibilityMaxValue
static NSObjectCGFloatValue *_kNSObjectMinValue = nil;
static CGFloat _danceUI_NSObjectMinValue(id, SEL);

@implementation NSObject (My_UIAccessibility)

@dynamic accessibilityContainer;
@dynamic accessibilityIdentifier;


+ (void)swizzledMethods {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL selector;
        selector = MY_GET_SELECTOR(_accessibility, User, Defined, Linked, UIElements);
        
        if ([NSObject instancesRespondToSelector:selector]) {
            Method method = class_getInstanceMethod(self, selector);
            _kNSObjectUserDefinedLinkedUIElements = (NSObjectUserDefinedLinkedUIElements *)class_replaceMethod(self, selector, (IMP)&_danceUI_NSObjectUserDefinedLinkedUIElements, method_getTypeEncoding(method));
        }
        selector = MY_GET_SELECTOR(_accessibility, Scroll, To, Visible);
        if ([self instancesRespondToSelector:selector]) {
            Method method = class_getInstanceMethod(self, selector);
            _kNSObjectScrollToVisible = (NSObjectScrollToVisible *)class_replaceMethod(self, selector, (IMP)&_danceUI_NSObjectScrollToVisible, method_getTypeEncoding(method));
        }

        selector = MY_GET_SELECTOR(_, accessibility, Role, Description);
        if ([self instancesRespondToSelector:selector]) {
            Method method = class_getInstanceMethod(self, selector);
            _kNSObjectRoleDescription = (NSObjectRoleDescription *)class_replaceMethod(self, selector, (IMP)&_danceUI_NSObjectRoleDescription, method_getTypeEncoding(method));
        }

        selector = MY_GET_SELECTOR(_, accessibility, Max, Value);
        if ([self instancesRespondToSelector:selector]) {
            Method method = class_getInstanceMethod(self, selector);
            _kNSObjectMaxValue = (NSObjectCGFloatValue *)class_replaceMethod(self, selector, (IMP)&_danceUI_NSObjectMaxValue, method_getTypeEncoding(method));
        }
        
        selector = MY_GET_SELECTOR(_, accessibility, Min, Value);
        if ([self instancesRespondToSelector:selector]) {
            Method method = class_getInstanceMethod(self, selector);
            _kNSObjectMinValue = (NSObjectCGFloatValue *)class_replaceMethod(self, selector, (IMP)&_danceUI_NSObjectMinValue, method_getTypeEncoding(method));
        }
    });
}

NSArray *_danceUI_NSObjectUserDefinedLinkedUIElements(id selfPtr, SEL selector) {
    return [selfPtr danceUI_accessibilityUserDefinedLinkedUIElements];
}

- (NSArray *)danceUI_accessibilityUserDefinedLinkedUIElements {
    if (_kNSObjectUserDefinedLinkedUIElements) {
        SEL selector = MY_GET_SELECTOR(_accessibility, User, Defined, Linked, UIElements);
        return _kNSObjectUserDefinedLinkedUIElements(self, selector);
    }
    return @[];
}

BOOL _danceUI_NSObjectScrollToVisible(id self, SEL selector) {
    return [self danceUI_accessibilityScrollToVisible];
}

- (BOOL)danceUI_accessibilityScrollToVisible {
    if (_kNSObjectScrollToVisible) {
        SEL selector = MY_GET_SELECTOR(_accessibility, Scroll, To, Visible);
        return _kNSObjectScrollToVisible(self, selector);
    }
    return false;
}

- (BOOL)respondsToSetIsAccessibilityElementBlock {
    SEL selector = MY_GET_SELECTOR(_set, Is, Accessibility, Element, Block, :);
    return [self respondsToSelector:selector];
}

- (void)danceUI_setIsAccessibilityElementBlock:(BOOL (^)(void))arg1 {
    SEL selector = MY_GET_SELECTOR(_set, Is, Accessibility, Element, Block, :);
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        if (impl) {
            typedef void (Func)(id, SEL, BOOL (^)(void));
            Func *func = (Func *)impl;
            func(self, selector, arg1);
        }
    }
}

- (BOOL)respondsToSetAccessibilityElementsHiddenBlock {
    SEL selector = MY_GET_SELECTOR(_, set, Accessibility, Elements, Hidden, Block, :);
    return [self respondsToSelector:selector];
}

- (void)danceUI_setAccessibilityElementsHiddenBlock:(BOOL (^)(void))body {
    SEL selector = MY_GET_SELECTOR(_, set, Accessibility, Elements, Hidden, Block, :);
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        if (impl) {
            typedef void (Func)(id, SEL, BOOL (^)(void));
            Func *func = (Func *)impl;
            func(self, selector, body);
        }
    }
}

- (BOOL)respondsToSetAccessibilityLinkedUIElementsBlock {
    SEL selector = MY_GET_SELECTOR(_, set, Accessibility, Linked, UIElements, Block:);
    return [self respondsToSelector:selector];
}

- (void)danceUI_setAccessibilityLinkedUIElementsBlock:(NSArray *_Nullable (^)(void))body {
    SEL selector = MY_GET_SELECTOR(_, set, Accessibility, Linked, UIElements, Block:);
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        if (impl) {
            typedef void (Func)(id, SEL, NSArray *(^)(void));
            Func *func = (Func *)impl;
            func(self, selector, body);
        }
    }
}

- (void)danceUI_accessibilitySetActionBlock:(BOOL (^)(id _Nullable))arg1 withValue:(id)arg2 forKey:(unsigned int)arg3 {
    SEL selector = MY_GET_SELECTOR(_, accessibility, Set, Action, Block:, with, Value:, forKey:);
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        typedef void (Func)(id, SEL, BOOL (^)(id _Nullable), id, unsigned int);
        Func *func = (Func *)impl;
        func(self, selector, arg1, arg2, arg3);
    }
}

NSString *_danceUI_NSObjectRoleDescription(id self, SEL selector) {
    return [self danceUI_accessibilityRoleDescription];
}

- (NSString *)danceUI_accessibilityRoleDescription {
    if (_kNSObjectRoleDescription) {
        SEL selector = MY_GET_SELECTOR(_, accessibility, Role, Description);
        return _kNSObjectRoleDescription(self, selector);
    }
    return @"";
}

CGFloat _danceUI_NSObjectMaxValue(id self, SEL selector) {
    return [self danceUI_accessibilityMaxValue];
}

- (CGFloat)danceUI_accessibilityMaxValue {
    if (_kNSObjectMaxValue) {
        SEL selector = MY_GET_SELECTOR(_, accessibility, Max, Value);
        return _kNSObjectMaxValue(self, selector);
    }
    return 0.0;
}

CGFloat _danceUI_NSObjectMinValue(id self, SEL selector) {
    return [self danceUI_accessibilityMinValue];
}

- (CGFloat)danceUI_accessibilityMinValue {
    if (_kNSObjectMinValue) {
        SEL selector = MY_GET_SELECTOR(_, accessibility, Min, Value);
        return _kNSObjectMinValue(self, selector);
    }
    return 0.0;
}

- (BOOL)respondsToAccessibilityCompareGeometry {
    SEL selector = MY_GET_SELECTOR(accessibility, Compare, Geometry:);
    return [self respondsToSelector:selector];
}

- (void)danceUI_accessibilityUnregister {
    SEL selector = MY_GET_SELECTOR(_accessibility, Unregister);
    if ([self respondsToSelector:selector]) {
        IMP impl = class_getMethodImplementation([self class], selector);
        typedef void (Func)(id, SEL);
        Func *func = (Func *)impl;
        func(self, selector);
    }
}

@end
