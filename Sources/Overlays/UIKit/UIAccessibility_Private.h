//
//  UIAccessibility_Private.h
//  Pods
//
//

#ifndef __UIKit_Private_UIAccessibility_h
#define __UIKit_Private_UIAccessibility_h

#import <UIKit/UIKit.h>

@interface NSObject (My_UIAccessibility)

@property (nullable, nonatomic, weak) id accessibilityContainer;

@property (nullable, nonatomic, copy) NSString *accessibilityIdentifier API_AVAILABLE(ios(5.0));

@property (nullable, nonatomic, copy, readonly) NSArray *danceUI_accessibilityUserDefinedLinkedUIElements;


+ (void)swizzledMethods;

- (BOOL)danceUI_accessibilityScrollToVisible;

- (BOOL)respondsToSetIsAccessibilityElementBlock;

- (void)danceUI_setIsAccessibilityElementBlock:(BOOL (^ _Nullable)(void))arg1;

- (BOOL)respondsToSetAccessibilityElementsHiddenBlock;

- (void)danceUI_setAccessibilityElementsHiddenBlock:(BOOL (^ _Nullable)(void))body;

- (BOOL)respondsToSetAccessibilityLinkedUIElementsBlock;

- (void)danceUI_setAccessibilityLinkedUIElementsBlock:(NSArray *_Nullable (^_Nonnull)(void))body;

- (void)danceUI_accessibilitySetActionBlock:(BOOL (^ _Nullable)(id _Nullable))arg1 withValue:(id _Nullable)arg2 forKey:(unsigned int)arg3;

- (nullable NSString *)danceUI_accessibilityRoleDescription;

- (CGFloat)danceUI_accessibilityMaxValue;

- (CGFloat)danceUI_accessibilityMinValue;

- (BOOL)respondsToAccessibilityCompareGeometry;

- (void)danceUI_accessibilityUnregister;

@end

#endif /* __UIKit_Private_UIAccessibility_h */
