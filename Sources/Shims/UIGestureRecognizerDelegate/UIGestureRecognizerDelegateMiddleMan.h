//
//  UIGestureRecognizerDelegateMiddleMan.h
//  MyShims
//
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// Forwards messages of `UIGestureRecognizerDelegate` to the `target` if the
/// `target` responds to the message's selector.
///
/// If its subclass implemented messages of `UIGestureRecognizerDelegate`, the
/// subclass's implementation would be invoked. You may forward the message to
/// the `target` at your will.
///
/// - Note: This is not a real "proxy" object (which forwards almost all the
/// messages to the `target`). Instead, it only forwards messages of
/// `UIGestureRecognizerDelegate`. Thus it is not a subclass of `NSProxy`.
///
@interface UIGestureRecognizerDelegateMiddleMan : NSObject<UIGestureRecognizerDelegate>

@property (nonatomic, weak, readonly) id<UIGestureRecognizerDelegate> target;

- (instancetype)initWithTarget:(id<UIGestureRecognizerDelegate>)target;

@end

NS_ASSUME_NONNULL_END
