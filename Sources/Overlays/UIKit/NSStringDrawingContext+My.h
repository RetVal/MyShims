//
//  NSStringDrawingContext+My.h
//  MyShims
//
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSStringDrawingContext (My)

@property (assign, nonatomic, setter=my_setBaselineOffset:) CGFloat my_baselineOffset;
@property (assign, nonatomic, setter=my_setFirstBaselineOffset:) CGFloat my_firstBaselineOffset;
@property (assign, nonatomic, setter=my_setScaledBaselineOffset:) CGFloat my_scaledBaselineOffset;
@property (assign, nonatomic, setter=my_setScaledLineHeight:) CGFloat my_scaledLineHeight;
@property (assign, nonatomic, setter=my_setMaximumNumberOfLines:) NSUInteger my_maximumNumberOfLines;
@property (assign, nonatomic, setter=my_setNumberOfLineFragments:) NSUInteger my_numberOfLineFragments;
@property (assign, nonatomic, setter=my_setActiveRenderers:) NSUInteger my_activeRenderers;
@property (assign, nonatomic, setter=my_setCachesLayout:) BOOL my_cachesLayout;
@property (assign, nonatomic, setter=my_setWantsBaselineOffset:) BOOL my_wantsBaselineOffset;
@property (assign, nonatomic, setter=my_setWantsNumberOfLineFragments:) BOOL my_wantsNumberOfLineFragments;
@property (assign, nonatomic, setter=my_setWantsScaledBaselineOffset:) BOOL my_wantsScaledBaselineOffset;
@property (assign, nonatomic, setter=my_setWantsScaledLineHeight:) BOOL my_wantsScaledLineHeight;
@property (assign, nonatomic, setter=my_setWrapsForTruncationMode:) BOOL my_wrapsForTruncationMode;
@property (strong, nonatomic, nullable, setter=my_setLayout:) id my_layout;

@end

NS_ASSUME_NONNULL_END
