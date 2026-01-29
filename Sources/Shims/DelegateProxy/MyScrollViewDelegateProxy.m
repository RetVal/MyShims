//
//  MyScrollViewDelegateProxy.m
//  MyShims
//

#import "MyScrollViewDelegateProxy.h"

@interface MyScrollViewDelegateProxy () {
@private
    __weak NSObject<UIScrollViewDelegate> *_masterDelegate;
    NSArray<NSObject<UIScrollViewDelegate> *> *_slaveDelegates;
}
@end

@implementation MyScrollViewDelegateProxy

+ (instancetype)proxyWithMasterDelegate:(NSObject<UIScrollViewDelegate> *)masterDelegate {
    return [self proxyWithMasterDelegate:masterDelegate slaveDelegates:@[]];
}

+ (instancetype)proxyWithMasterDelegate:(NSObject<UIScrollViewDelegate> *)masterDelegate slaveDelegates:(NSArray<NSObject<UIScrollViewDelegate> *> *)slaveDelegates {
    return [[self alloc] initWithMasterDelegate:masterDelegate slaveDelegates:slaveDelegates];
}

- (instancetype)initWithMasterDelegate:(NSObject<UIScrollViewDelegate> *)masterDelegate slaveDelegates:(NSArray<NSObject<UIScrollViewDelegate> *> *)slaveDelegates {
    _masterDelegate = masterDelegate;
    _slaveDelegates = slaveDelegates;
    return self;
}

- (NSObject<UIScrollViewDelegate> *)masterDelegate {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return masterDelegate;
}

- (NSArray<NSObject<UIScrollViewDelegate> *> *)slaveDelegates {
    return _slaveDelegates;
}

#pragma mark - Proxy

- (Class)class {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate class];
}

- (Class)superclass {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate superclass];
}

- (BOOL)isEqual:(id)object {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate isEqual:object];
}

- (NSUInteger)hash {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate hash];
}

- (instancetype)self {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return (MyScrollViewDelegateProxy *)masterDelegate;
}

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Warc-performSelector-leaks"

- (id)performSelector:(SEL)aSelector {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate performSelector:aSelector];
}

- (id)performSelector:(SEL)aSelector withObject:(id)object {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate performSelector:aSelector withObject:object];
}

- (id)performSelector:(SEL)aSelector withObject:(id)object1 withObject:(id)object2 {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate performSelector:aSelector withObject:object1 withObject:object2];
}

#pragma clang diagnostic pop

- (BOOL)isProxy {
    return YES;
}

- (BOOL)isKindOfClass:(Class)aClass {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate isKindOfClass:aClass];
}

- (BOOL)isMemberOfClass:(Class)aClass {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate isMemberOfClass:aClass];
}

- (BOOL)conformsToProtocol:(Protocol *)aProtocol {
    return [_masterDelegate conformsToProtocol:aProtocol];
}

- (BOOL)respondsToSelector:(SEL)aSelector {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    if ([masterDelegate respondsToSelector:aSelector]) {
        return YES;
    }
    for (NSObject<UIScrollViewDelegate> *slave in _slaveDelegates) {
        if ([slave respondsToSelector:aSelector]) {
            return YES;
        }
    }
    return NO;
}

- (NSString *)description {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate description];
}

- (NSString *)debugDescription {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    return [masterDelegate description];
}

- (NSMethodSignature *)methodSignatureForSelector:(SEL)sel {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    if ([masterDelegate respondsToSelector:sel]) {
        return [masterDelegate methodSignatureForSelector:sel];
    }
    
    for (NSObject<UIScrollViewDelegate> *slave in _slaveDelegates) {
        if (![slave respondsToSelector:sel]) {
            continue;
        }
        return [slave methodSignatureForSelector:sel];
    }
    
    return [NSObject instanceMethodSignatureForSelector:@selector(init)];
}

- (void)forwardInvocation:(NSInvocation *)invocation {
    NSObject<UIScrollViewDelegate> *masterDelegate = _masterDelegate;
    SEL selector = invocation.selector;
    for (NSObject<UIScrollViewDelegate> *slave in _slaveDelegates) {
        if (![slave respondsToSelector:selector]) {
            continue;
        }
        [invocation invokeWithTarget:slave];
    }
    if ([masterDelegate respondsToSelector:selector]) {
        [invocation invokeWithTarget:masterDelegate];
    }
}

@end
