//
//  UIApplication+My.h
//  MyShims
//
//

#if defined(DEBUG) || defined(DANCE_UI_INHOUSE)

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIApplication (My)
// Test API
- (void)my_startedTest:(nullable NSString *)name;
- (void)my_finishedTest:(nullable NSString *)name;
- (void)my_failedTest:(nullable NSString *)name withFailure:(NSError**)failure;
- (nullable NSString *)my__launchTestName;
@end

@interface UIWindowScene (My)
@property (nonatomic, readonly) UIUserInterfaceStyle my__systemUserInterfaceStyle;
@end

NS_ASSUME_NONNULL_END

#endif
