//
//  NSObject+My.m
//  MyShims
//
//  Created on 2024/10/30.
//

#import "NSObject+My.h"
#import <objc/runtime.h>

@implementation NSObject (My)

+ (BOOL)my_swizzleInstanceMethod:(SEL)origSelector with:(SEL)newSelector
{
    Method originalMethod = class_getInstanceMethod(self, origSelector);
    Method swizzledMethod = class_getInstanceMethod(self, newSelector);
    if (!originalMethod || !swizzledMethod){
        return NO;
    }
    class_replaceMethod(self,
                        origSelector,
                        class_replaceMethod(self,
                                            newSelector,
                                            method_getImplementation(originalMethod),
                                            method_getTypeEncoding(originalMethod)),
                        method_getTypeEncoding(swizzledMethod));
    return YES;
}

+ (BOOL)my_swizzleClassMethod:(SEL)origSelector with:(SEL)newSelector
{
    Class cls = [self class];
    Method originalMethod = class_getClassMethod(cls, origSelector);
    Method swizzledMethod = class_getClassMethod(cls, newSelector);
    if (!originalMethod || !swizzledMethod) {
        return NO;
    }
    Class metacls = objc_getMetaClass(class_getName(cls));
    class_replaceMethod(metacls,
                        origSelector,
                        class_replaceMethod(metacls,
                                            newSelector,
                                            method_getImplementation(originalMethod),
                                            method_getTypeEncoding(originalMethod)),
                        method_getTypeEncoding(swizzledMethod));
    return YES;
}

@end
