//
//  NSObject+My.h
//  MyShims
//
//  Created on 2024/10/30.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSObject (My)

+ (BOOL)my_swizzleClassMethod:(SEL)origSelector with:(SEL)newSelector;

+ (BOOL)my_swizzleInstanceMethod:(SEL)origSelector with:(SEL)newSelector;

@end

NS_ASSUME_NONNULL_END
