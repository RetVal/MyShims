//
//  UIHookFreeView.h
//  Pods
//
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/** A base class free from Objective-C method swizzle against some key methods.
 
 - Note: My's internal `UIView` derived classes are required to be
 low-overhead in all aspects. `UIHookFreeView` is here to prevent outside
 components adding additional overhead to My's internal `UIView` derived
 classes.
 */
@interface UIHookFreeView: UIView

@end

NS_ASSUME_NONNULL_END

