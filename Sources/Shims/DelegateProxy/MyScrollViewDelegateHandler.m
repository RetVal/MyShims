//
//  MyScrollViewDelegateHandler.m
//  MyShims
//
//

#import <Foundation/Foundation.h>
#import <objc/runtime.h>
#import "MyScrollViewDelegateProxy.h"
#import "UIScrollView+DelegateProxy.h"

static const void *UIScrollViewDelegateHandler = &UIScrollViewDelegateHandler;

@interface MyScrollViewDelegateHandler: NSObject {
@public
    MyScrollViewDelegateProxy *_delegateProxy;
}

@property (nonatomic, weak, nullable) UIScrollView *scrollView;

+ (instancetype)handlerWithScrollView:(UIScrollView *)scrollView;

- (void)addSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate;

- (void)removeSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate;

@end

@implementation MyScrollViewDelegateHandler

+ (instancetype)handlerWithScrollView:(UIScrollView *)scrollView {
    MyScrollViewDelegateHandler *handler = [[MyScrollViewDelegateHandler alloc] init];
    handler.scrollView = scrollView;
    [handler handleCollectionViewDelegateChange];
    return handler;
}

- (void)addSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate {
    NSArray<NSObject<UIScrollViewDelegate> *> *slaveDelegates = [self->_delegateProxy slaveDelegates];
    if ([slaveDelegates containsObject:delegate]) {
        return;
    }
    if (slaveDelegates == nil) {
        slaveDelegates = @[];
    }
    
    NSMutableArray *newSlaveDelegates = [slaveDelegates mutableCopy];
    [newSlaveDelegates addObject:delegate];
    self->_delegateProxy = [MyScrollViewDelegateProxy proxyWithMasterDelegate:[self->_delegateProxy masterDelegate] slaveDelegates: newSlaveDelegates];
    self.scrollView.delegate = self->_delegateProxy;
}

- (void)removeSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate {
    NSArray<NSObject<UIScrollViewDelegate> *> *slaveDelegates = [self->_delegateProxy slaveDelegates];
    if (![slaveDelegates containsObject:delegate]) {
        return;
    }
    NSMutableArray *newSlaveDelegates = [slaveDelegates mutableCopy];
    [newSlaveDelegates removeObject:delegate];
    self->_delegateProxy = [MyScrollViewDelegateProxy proxyWithMasterDelegate:[self->_delegateProxy masterDelegate] slaveDelegates: newSlaveDelegates];
    self.scrollView.delegate = self->_delegateProxy;
}

- (void)handleCollectionViewDelegateChange {
    [self.scrollView addObserver:self forKeyPath:@"delegate" options:NSKeyValueObservingOptionNew context:nil];
}

- (void)observeValueForKeyPath:(NSString *)keyPath 
                      ofObject:(id)object
                        change:(NSDictionary *)change 
                       context:(void *)context {
    if ([keyPath isEqualToString:@"delegate"]) {
        id<UIScrollViewDelegate> newDelegate = change[NSKeyValueChangeNewKey];
        [self __scrollViewDelegateDidChanged:newDelegate];
    }
}

- (void)__scrollViewDelegateDidChanged:(NSObject<UIScrollViewDelegate> *)delegate {
    if ((id)self->_delegateProxy == delegate) {
        return;
    }
    
    if ([delegate isProxy] &&
        objc_getClass(object_getClassName(delegate)) == [MyScrollViewDelegateProxy class]) {
        self->_delegateProxy = delegate;
        return;
    }
    
    if (delegate == nil) {
        NSArray<NSObject<UIScrollViewDelegate> *> *slaveDelegates = [self->_delegateProxy slaveDelegates];
        if (slaveDelegates.count == 0) {
            self->_delegateProxy = nil;
            return;
        }
        [self setDelegateWithMasterDelegate:nil slaveDelegates: slaveDelegates];
    } else {
        [self setDelegateWithMasterDelegate:delegate slaveDelegates:[self->_delegateProxy slaveDelegates]];
    }
}

- (void)setDelegateWithMasterDelegate:(NSObject<UIScrollViewDelegate> *)master
                       slaveDelegates:(NSArray<NSObject<UIScrollViewDelegate> *> *)slaveDelegates {
    self->_delegateProxy = [MyScrollViewDelegateProxy proxyWithMasterDelegate:master slaveDelegates:slaveDelegates];
    self.scrollView.delegate = self->_delegateProxy;
}

@end


@implementation UIScrollView(MyDelegateProxy)

- (UIScrollView *)my_initWithFrame:(CGRect)frame {
    if ([self my_needsDelegateProxy]) {
        [self createDelegateHandler];
    }
    UIScrollView *scrollView = [self my_initWithFrame:frame];
    return scrollView;
}


- (void)my_setDelegateHandler:(MyScrollViewDelegateHandler *)handler {
    objc_setAssociatedObject(self, UIScrollViewDelegateHandler, handler, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (MyScrollViewDelegateHandler *)createDelegateHandler {
    MyScrollViewDelegateHandler *handler = [MyScrollViewDelegateHandler handlerWithScrollView: self];
    [self my_setDelegateHandler:handler];
    return handler;
}

- (MyScrollViewDelegateHandler * __nullable)delegateHandler {
    MyScrollViewDelegateHandler *handler = objc_getAssociatedObject(self, UIScrollViewDelegateHandler);
    return handler;
}

- (void)my_addSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate {
    [[self delegateHandler] addSlaveDelegate:delegate];
}

- (void)my_removeSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate {
    [[self delegateHandler] removeSlaveDelegate:delegate];
}

- (BOOL)my_needsDelegateProxy {
    return NO;
}

@end
