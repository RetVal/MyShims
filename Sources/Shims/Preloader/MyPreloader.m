//
//  MyPreloader.m
//  MyShims
//

#include "MyDebuggerSymbol.h"
#include "MyPreloader.h"

#include "__QuartzCore_Private.h"
#include "__CoreGraphics_Private.h"
#include "__CoreText_UIKitPrivate.h"
#include "__CGContext_Private.h"
#include "__UIKit_Private.h"
#include "UICollectionView+My.h"
#include "UICollectionViewCell+My.h"
#include "UIHookFreeView.h"
#include "_MyTextField.h"
#include "MyPreloadShims.h"

typedef struct _MyPreloadEntry {
    void **functionPtr;
    const char *moduleName;
    const char *symbolName;
} MyPreloadEntry;

#define _MyPreloadEntryGetFunctionPointer(SYMBOL_NAME) __My##SYMBOL_NAME##FunctionPtr

#define _MyPreloadEntryStringify(X) #X

#define MyPreloadEntryMake(MODULE_NAME, SYMBOL_NAME) { \
    .functionPtr = (void **)&_MyPreloadEntryGetFunctionPointer(SYMBOL_NAME), \
    .moduleName = #MODULE_NAME, \
    .symbolName = _MyPreloadEntryStringify(_ ## SYMBOL_NAME) \
}

static MyPreloadEntry preload_entries[] = {
    MyPreloadEntryMake(QuartzCore,     CALayerMapGeometry),
    MyPreloadEntryMake(CoreGraphics,   CGColorTransformConvertColorComponents),
    MyPreloadEntryMake(CoreGraphics,   CGColorTransformCreate),
    MyPreloadEntryMake(CoreGraphics,   CGContextGetAlpha),
    MyPreloadEntryMake(CoreGraphics,   CGContextGetBlendMode),
    MyPreloadEntryMake(CoreGraphics,   CGContextSetInterpolationQuality),
    MyPreloadEntryMake(CoreGraphics,   CGContextSetCTM),
    MyPreloadEntryMake(CoreText,       CTFontCopySystemUIFontExcessiveLineHeightCharacterSet),
    MyPreloadEntryMake(CoreText,       CTFontDescriptorCreateWithTextStyle),
    MyPreloadEntryMake(CoreText,       CTFontGetLanguageAwareOutsets),
};

static void load_private_symbols(void) {
    size_t count = sizeof(preload_entries) / sizeof(MyPreloadEntry);
    MyDebuggerSymbolHandle reusableModuleHandle = NULL;
    const char *reusableModuleName = NULL;
    
    for (size_t index = 0; index < count; index ++) {
        void **functionPtr = preload_entries[index].functionPtr;
        const char *moduleName = preload_entries[index].moduleName;
        const char *symbolName = preload_entries[index].symbolName;
        if (reusableModuleHandle == NULL || reusableModuleName != moduleName) {
            reusableModuleName = moduleName;
            if (reusableModuleHandle != NULL) {
                MyDebuggerCloseHandle(reusableModuleHandle);
            }
            reusableModuleHandle = MyDebuggerOpenMachO(reusableModuleName);
        }
        (*functionPtr) = MyDebuggerFindSymbol(reusableModuleHandle, symbolName);
        assert((*functionPtr) != NULL);
    }
    
    if (reusableModuleHandle != NULL) {
        MyDebuggerCloseHandle(reusableModuleHandle);
    }
}

void my_pre_main(void) {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        load_private_symbols();
        [NSObject my_preload];
        [UITextField my_preload];
        [UIResponder my_preload];
        [UIView my_preload];
        [UITraitCollection my_preload];
        [UIScrollView my_preload];
        [UIGestureRecognizer my_preload];
        [UIFocusSystem my_preload];
        [NSTextStorage my_preload];
        [NSLayoutManager my_preload];
        [MyCollectionViewUnexpectedReusableView my_preload];
        [UICollectionView my_preload];
        [UICollectionViewCell my_preload];
        MyPreloadShims();
    });
}

#if !FEAT_ACTIVE_PREMAIN_LOADING

@interface __MyPreloader: NSObject

@end

@implementation __MyPreloader

+ (void)load {
    my_pre_main();
}

@end

#endif
