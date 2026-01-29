//
//  UICollectionViewCell+My.m
//  MyShims
//
//

#import <UIKit/UIKit.h>
#import "MyGetSelector.h"
#import <objc/runtime.h>
#import <objc/message.h>
#import "NSObject+My.h"

@interface UICollectionViewCell (MyCell)

- (void)my_layoutSubviews;

@end

@implementation UICollectionViewCell (My)

+ (void)my_preload {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        SEL sel_myShims_layoutSubviews = MY_GET_SELECTOR(layout, Sub, views);
        if ([self instancesRespondToSelector:sel_myShims_layoutSubviews]) {
            [self my_swizzleInstanceMethod:sel_myShims_layoutSubviews with:@selector(_myShims_layoutSubviews)];
        }
    });
}

- (void)_myShims_layoutSubviews {
    [self _myShims_layoutSubviews];
    [self my_layoutSubviews];
}

- (void)my_layoutSubviews {
    
}

@end
