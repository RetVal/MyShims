//
//  UIScrollView+DelegateProxy.h
//  MyShims
//
//

#ifndef UIScrollView_DelegateProxy_h
#define UIScrollView_DelegateProxy_h

#import <UIKit/UIKit.h>

NS_HEADER_AUDIT_BEGIN(nullability, sendability)

@interface UIScrollView(MyDelegateProxy)

- (UIScrollView *)my_initWithFrame:(CGRect)frame;

- (void)my_addSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate;

- (void)my_removeSlaveDelegate:(NSObject<UIScrollViewDelegate> *)delegate;

- (BOOL)my_needsDelegateProxy;

@end

NS_HEADER_AUDIT_END(nullability, sendability)

#endif /* UIScrollView_DelegateProxy_h */
