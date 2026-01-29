//
//  UICollectionView+My.m
//  MyShims
//


#import <UIKit/UIKit.h>
#import "MyGetSelector.h"
#import <objc/runtime.h>
#import <objc/message.h>
#import "UIScrollView+DelegateProxy.h"
#import "UICollectionView+My.h"
#import "NSObject+My.h"

@implementation MyCollectionViewUnexpectedReusableView

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        Class class = [self class];
        SEL exchangeMethod1 = MY_GET_SELECTOR(_wa, sDequ, eued);
        if ([self instancesRespondToSelector:exchangeMethod1]) {
            SEL toSelector = @selector(danceuiWasDequeued);
            Method toMethod = class_getInstanceMethod(self, toSelector);
            class_addMethod(class, exchangeMethod1, method_getImplementation(toMethod), method_getTypeEncoding(toMethod));
        }
        
        SEL exchangeMethod2 = MY_GET_SELECTOR(_el, ement, Kind);
        if ([self instancesRespondToSelector:exchangeMethod2]) {
            SEL toSelector = @selector(danceuiElementKind);
            Method toMethod = class_getInstanceMethod(self, toSelector);
            class_addMethod(class, exchangeMethod2, method_getImplementation(toMethod), method_getTypeEncoding(toMethod));
        }
    });
}

- (instancetype)initWithElementKind:(NSString *)kind {
    self = [super initWithFrame: CGRectZero];
    self.elementKind = kind;
    return self;
}

- (bool)danceuiWasDequeued {
    return YES;
}

- (NSString *)danceuiElementKind {
    return self.elementKind;
}

@end

@interface UICollectionReusableView (My)

- (void)my_collectionView:(UICollectionView *)collectionView
               willDisplayCell:(UICollectionViewCell *)cell
            forItemAtIndexPath:(NSIndexPath *)indexPath;

- (void)my_collectionView:(UICollectionView *)collectionView
          didEndDisplayingCell:(UICollectionViewCell *)cell
            forItemAtIndexPath:(NSIndexPath *)indexPath;

// my_collectionView:willDisplaySupplementaryView:forElementKind:atIndexPath:
- (void)my_collectionView:(UICollectionView *)collectionView
  willDisplaySupplementaryView:(UICollectionReusableView *)supplementaryView
                forElementKind:(NSString *)kind
                   atIndexPath:(NSIndexPath *)indexPath;

- (void)my_collectionView:(UICollectionView *)collectionView
didEndDisplayingSupplementaryView:(UICollectionReusableView *)supplementaryView
                forElementKind:(NSString *)kind
                   atIndexPath:(NSIndexPath *)indexPath;

- (BOOL)rx_shouldConstrainWidth;

- (BOOL)rx_shouldConstrainHeight;

@end


@interface UIScrollView (My)

- (void)my_scrollViewDidEndDecelerating:(UIScrollView *)scrollView;

- (void)my_scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView;

- (void)my_scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate;

- (void)my_scrollViewDidScroll:(UIScrollView *)scrollView;

@end

@implementation UICollectionReusableView (My)

- (BOOL)my_shouldConstrainWidth {
    if ([self respondsToSelector:@selector(rx_shouldConstrainWidth)]) {
        return [self rx_shouldConstrainWidth];
    }
    return YES;
}

- (BOOL)my_shouldConstrainHeight {
    if ([self respondsToSelector:@selector(rx_shouldConstrainHeight)]) {
        return [self rx_shouldConstrainHeight];
    }
    return YES;
}

@end

@interface MyCollectionViewDelegate: NSObject<UICollectionViewDelegate, UIScrollViewDelegate>

@end

@implementation MyCollectionViewDelegate

- (void)collectionView:(UICollectionView *)collectionView willDisplayCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath {
    if ([cell respondsToSelector:@selector(my_collectionView:willDisplayCell:forItemAtIndexPath:)]) {
        [cell my_collectionView:collectionView willDisplayCell:cell forItemAtIndexPath:indexPath];
    }
}

- (void)collectionView:(UICollectionView *)collectionView didEndDisplayingCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath {
    if ([cell respondsToSelector:@selector(my_collectionView:didEndDisplayingCell:forItemAtIndexPath:)]) {
        [cell my_collectionView:collectionView didEndDisplayingCell:cell forItemAtIndexPath:indexPath];
    }
}

- (void)collectionView:(UICollectionView *)collectionView willDisplaySupplementaryView:(UICollectionReusableView *)view forElementKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath {
    if ([view respondsToSelector:@selector(my_collectionView:willDisplaySupplementaryView:forElementKind:atIndexPath:)]) {
        [view my_collectionView:collectionView willDisplaySupplementaryView:view forElementKind:elementKind atIndexPath:indexPath];
    }
}

- (void)collectionView:(UICollectionView *)collectionView didEndDisplayingSupplementaryView:(UICollectionReusableView *)view forElementOfKind:(NSString *)elementKind atIndexPath:(NSIndexPath *)indexPath {
    if ([view respondsToSelector:@selector(my_collectionView:didEndDisplayingSupplementaryView:forElementKind:atIndexPath:)]) {
        [view my_collectionView:collectionView didEndDisplayingSupplementaryView:view forElementKind:elementKind atIndexPath:indexPath];
    }
}
        
- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    if ([scrollView respondsToSelector:@selector(my_scrollViewDidEndDecelerating:)]) {
        [scrollView my_scrollViewDidEndDecelerating:scrollView];
    }
}

- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    if ([scrollView respondsToSelector:@selector(my_scrollViewDidEndScrollingAnimation:)]) {
        [scrollView my_scrollViewDidEndScrollingAnimation:scrollView];
    }
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    if ([scrollView respondsToSelector:@selector(my_scrollViewDidEndDragging:willDecelerate:)]) {
        [scrollView my_scrollViewDidEndDragging:scrollView willDecelerate:decelerate];
    }
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if ([scrollView respondsToSelector:@selector(my_scrollViewDidScroll:)]) {
        [scrollView my_scrollViewDidScroll:scrollView];
    }
}

@end

@implementation UICollectionView (My)

- (BOOL)my_needsDelegateProxy {
    // UICollectionView delegate needs to proxy/forward both UIScrollViewDelegate and UICollectionViewDelegate selectors.
    return YES;
}

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL sel_myShims_initWithFrameLayout = MY_GET_SELECTOR(initWith, Frame:, collection, ViewLayout:);
        if ([self instancesRespondToSelector:sel_myShims_initWithFrameLayout]) {
            [self my_swizzleInstanceMethod:sel_myShims_initWithFrameLayout with:@selector(_myShims_initWithFrame:collectionViewLayout:)];
        }
    });
}

- (UICollectionView *)_myShims_initWithFrame:(CGRect)frame collectionViewLayout:(UICollectionViewLayout *)layout {
    UICollectionView *collectionView = [self _myShims_initWithFrame:frame collectionViewLayout:layout];
    [collectionView my_addSlaveDelegate:[[MyCollectionViewDelegate alloc] init]];
    return collectionView;
}



@end
