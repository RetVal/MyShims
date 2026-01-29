//
//  UIGestureRecognizerDelegateMiddleMan.m
//  MyShims
//

#import  <objc/runtime.h>
#import "UIGestureRecognizerDelegateMiddleMan.h"

static BOOL sel_belongsToProtocol(SEL selector, Protocol * protocol);

@implementation UIGestureRecognizerDelegateMiddleMan

- (instancetype)initWithTarget:(id<UIGestureRecognizerDelegate>)target {
    _target = target;
    return self;
}

- (id)forwardingTargetForSelector:(SEL)selector {
    if (_target && sel_belongsToProtocol(selector, @protocol(UIGestureRecognizerDelegate))) {
        return _target;
    }
    return [super forwardingTargetForSelector: selector];
}

- (BOOL)respondsToSelector:(SEL)aSelector {
    /// Whether the object responds to a selector depends on the `target`. This
    /// is because that for an optional protocol message, an unimplemented one
    /// is different from the one returning a value (event the value is `NO` or
    /// `0`) at the message sender's perspective.
    BOOL isDelegateMessage = sel_belongsToProtocol(aSelector, @protocol(UIGestureRecognizerDelegate));
    if (_target && isDelegateMessage) {
        return [_target respondsToSelector: aSelector];
    }
    if (!isDelegateMessage && [super respondsToSelector: aSelector]) {
        return YES;
    }
    return NO;
}

@end

BOOL sel_belongsToProtocol(SEL selector, Protocol * protocol) {
    for (int optionBits = 0; optionBits < (1 << 2); optionBits++) {
        BOOL required = optionBits & 1;
        BOOL instance = !(optionBits & (1 << 1));

        struct objc_method_description methodDescription = protocol_getMethodDescription(protocol, selector, required, instance);
        if (methodDescription.name || methodDescription.types) {
            return YES;
        }
    }

    return NO;
}
