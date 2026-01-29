//
//  UIHookFreeView.m
//  MyShims
//

#import <UIKit/UIKit.h>
#include <objc/message.h>
#import "UIHookFreeView.h"
#import "MyLazyFunctionLoader.h"

typedef id (*UIViewInitWithFrame)(id, SEL, CGRect);

// Stubbed: Feature flags not available in standalone MyShims.
// Always uses the default fallback implementation.
void * __MyShims_preload_initWithFrame(void) {
    return NULL;
}

@implementation UIHookFreeView

- (instancetype)initWithFrame:(CGRect)frame {
    UIViewInitWithFrame kUIViewInitWithFrame = (UIViewInitWithFrame)__MyShims_preload_initWithFrame();
    if (kUIViewInitWithFrame) {
        self = kUIViewInitWithFrame(self, _cmd, frame);
    } else {
        self = [super initWithFrame:frame];
    }
    return self;
}

@end
