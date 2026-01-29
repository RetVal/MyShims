//
//  MyScrollViewDelegateProxy.h
//  MyShims
//
//  Copy from RxCollectionViewDelegateProxy

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MyScrollViewDelegateProxy : NSProxy <UIScrollViewDelegate>

+ (instancetype)proxyWithMasterDelegate:(NSObject<UIScrollViewDelegate> *)masterDelegate;

+ (instancetype)proxyWithMasterDelegate:(NSObject<UIScrollViewDelegate> *)masterDelegate slaveDelegates:(NSArray<NSObject<UIScrollViewDelegate> *> *)slaveDelegates;

- (NSObject<UIScrollViewDelegate> *)masterDelegate;

- (NSArray<NSObject<UIScrollViewDelegate> *> *)slaveDelegates;

@end

NS_ASSUME_NONNULL_END
