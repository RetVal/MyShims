//
//  _MyTextField.m
//  MyShims
//

#import "_MyTextField.h"

#import "MyGetSelector.h"
#import <objc/runtime.h>
#import <objc/message.h>
#import "NSObject+My.h"

#pragma mark Interfaces

/// This protocol offers APIs in `_UICascadingTextStorage` of UIKitCore.
@protocol _MyShims_CascadingTextStorage<NSObject>

@property (nonatomic, copy) NSDictionary<NSAttributedStringKey,id> * defaultAttributes NS_AVAILABLE_IOS(12.1);

@end

/// This protocol offers APIs in `UITextInputController` of UIKitCore.
@protocol _MyShims_TextInputController<NSObject>

/// Marked `NS_UNAVAILABLE` to forbid direct use of private API.
- (void)_selectionGeometryChanged NS_AVAILABLE_IOS(11.1.2) NS_UNAVAILABLE;

- (void)my__selectionGeometryChanged NS_AVAILABLE_IOS(11.1.2);

/// Marked `NS_UNAVAILABLE` to forbid direct use of private API.
- (void)_addToTypingAttributes:(NSAttributedStringKey)key value:(id)value NS_AVAILABLE_IOS(11.1.2) NS_UNAVAILABLE;

- (void)my__addToTypingAttributes:(NSAttributedStringKey)key value:(id)value NS_AVAILABLE_IOS(11.1.2);

@end

@interface UITextField(MyBridged)

@property (nonatomic, readonly) NSTextStorage<_MyShims_CascadingTextStorage> * textStorage NS_AVAILABLE_IOS(11.1.2);

/// Marked `NS_UNAVAILABLE` to forbid direct use of private API.
@property (nonatomic, readonly) id<_MyShims_TextInputController> _inputController NS_AVAILABLE_IOS(11.1.2) NS_UNAVAILABLE;

/// Marked `NS_UNAVAILABLE` to forbid direct use of private API.
@property (nonatomic, readonly) BOOL _fieldEditorAttached NS_AVAILABLE_IOS(11.1.2) NS_UNAVAILABLE;

/// Marked `NS_UNAVAILABLE` to forbid direct use of private API.
- (void)_invalidateAllGlyphsAndTextLayout NS_AVAILABLE_IOS(11.1.2) NS_UNAVAILABLE;

@end

@interface UITextField(_MyTextField)
@property (nonatomic, readonly) id<_MyShims_TextInputController> my__inputController NS_AVAILABLE_IOS(11.1.2);
@property (nonatomic, readonly) BOOL my__fieldEditorAttached NS_AVAILABLE_IOS(11.1.2);
- (void)my__invalidateAllGlyphsAndTextLayout NS_AVAILABLE_IOS(11.1.2);
@end

#pragma mark Implementations

@implementation NSObject(_MyShims_UITextInputController)

- (void)my__selectionGeometryChanged
{
    [self my__selectionGeometryChanged];
}

- (void)my__addToTypingAttributes:(NSAttributedStringKey)key value:(id)value
{
    [self my__addToTypingAttributes: key value: value];
}

+ (void)my_preload
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (@available(iOS 14.0, *)) {
            // DO NOT HOOK POST FROM iOS 14.0
        } else if (@available(iOS 13.0, *)) {
            NSArray * classNameComponents = [NSArray arrayWithObjects: @"UI", @"Text", @"Input", @"Controller", nil];
            NSString * className = [classNameComponents componentsJoinedByString: @""];
            Class kls = NSClassFromString(className);
            [kls my_swizzleInstanceMethod:MY_GET_SELECTOR(_, selection, Geometry, Changed) with:@selector(my__selectionGeometryChanged)];
            [kls my_swizzleInstanceMethod:MY_GET_SELECTOR(_, add,To, Typing, Attributes, :, value, :) with:@selector(my__addToTypingAttributes:value:)];
        } else {
            // DO NOT HOOK PRIOR TO iOS 13.0
        }
    });
}

@end

@implementation UITextField(_MyTextField)

- (id<_MyShims_TextInputController>)my__inputController
{
    return [self my__inputController];
}

- (BOOL)my__fieldEditorAttached
{
    return [self my__fieldEditorAttached];
}

- (void)my__invalidateAllGlyphsAndTextLayout
{
    [self my__invalidateAllGlyphsAndTextLayout];
}

+ (void)my_preload
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (@available(iOS 14.0, *)) {
            // DO NOT HOOK POST FROM iOS 14.0
        } else if (@available(iOS 13.0, *)) {
            Class kls = self;
            [kls my_swizzleInstanceMethod:MY_GET_SELECTOR(_, input, Controller) with:@selector(my__inputController)];
            [kls my_swizzleInstanceMethod:MY_GET_SELECTOR(_, field, Editor, Attached) with:@selector(my__fieldEditorAttached)];
            [kls my_swizzleInstanceMethod:MY_GET_SELECTOR(_, invalidate, All, Glyphs, And, Text, Layout) with:@selector(my__invalidateAllGlyphsAndTextLayout)];
        } else {
            // DO NOT HOOK PRIOR TO iOS 13.0
        }
    });
}

@end

@implementation _MyTextField

- (void)setDefaultTextAttributes:(NSDictionary<NSAttributedStringKey,id> *)defaultTextAttributes
{
    if (@available(iOS 14.0, *)) {
        [super setDefaultTextAttributes: defaultTextAttributes];
    } else if (@available(iOS 13.0, *)) {
        [self my_setDefaultTextAttributes: defaultTextAttributes];
    } else {
        [super setDefaultTextAttributes: defaultTextAttributes];
    }
}

- (void)my_setDefaultTextAttributes:(NSDictionary<NSAttributedStringKey,id> *)defaultTextAttributes NS_AVAILABLE_IOS(13) NS_DEPRECATED_IOS(13.0, 14.0)
{
    NSTextStorage<_MyShims_CascadingTextStorage> * textStorage = self.textStorage;
    textStorage.defaultAttributes = nil;
    NSMutableDictionary<NSAttributedStringKey,id> * mutableDefaultAttributes = [textStorage.defaultAttributes mutableCopy];
    [mutableDefaultAttributes addEntriesFromDictionary: defaultTextAttributes];
    UIFont * font = [mutableDefaultAttributes objectForKey: NSFontAttributeName];
    self.font = font;
    NSParagraphStyle * paragraphStyle = [defaultTextAttributes objectForKey: NSParagraphStyleAttributeName];
    self.textAlignment = paragraphStyle.alignment;
    // iOS 13 calls to
    // `[textStorage setAttributes: @{} range: NSMakeRange(0, textStorage.length)];`
    // before
    // `textStorage.defaultAttributes = mutableDefaultAttributes;`
    // This leads the UITextField resets the font of the input attributed texts as long as user inputting characters.
    textStorage.defaultAttributes = mutableDefaultAttributes;
    [textStorage setAttributes: @{} range: NSMakeRange(0, textStorage.length)];
    [self my__invalidateAllGlyphsAndTextLayout];
    if ([self my__fieldEditorAttached]) {
        [defaultTextAttributes enumerateKeysAndObjectsUsingBlock:^(NSAttributedStringKey key, id  value, BOOL * stop) {
            [self.my__inputController my__addToTypingAttributes: key value: value];
        }];
        [self.my__inputController my__selectionGeometryChanged];
    }
    [self setNeedsLayout];
}

@end
