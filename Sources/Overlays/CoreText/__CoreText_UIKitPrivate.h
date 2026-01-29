//
//  __CoreText_UIKitPrivate.h
//  Pods
//
//

#ifndef __CoreText_UIKitPrivate
#define __CoreText_UIKitPrivate

#import <CoreText/CoreText.h>

CF_IMPLICIT_BRIDGING_ENABLED
CF_EXTERN_C_BEGIN
CF_ASSUME_NONNULL_BEGIN

CF_EXPORT const CFStringRef MyCTUIFontTextStyleBody;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleCallout;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleCaption1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleCaption2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleEmphasizedBody;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleFootnote;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleFootnote1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleFootnote2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleHeadline;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleHeadline1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleHeadline2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleHeadline3;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleItalicBody;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSection1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSection2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSection3;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleShortBody;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleShortCaption1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleShortFootnote;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleShortHeadline;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleShortSubhead;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSubhead;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSubhead1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSubhead2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSubtitle1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSubtitle2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleSubtitle3;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleTallBody;

API_AVAILABLE(ios(11.0))
CF_EXPORT const CFStringRef MyCTUIFontTextStyleTitle0;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleTitle1;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleTitle2;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleTitle3;
CF_EXPORT const CFStringRef MyCTUIFontTextStyleTitle4;

CF_EXPORT const CFStringRef MyCTFontUIFontDesignAlternate;
API_AVAILABLE(ios(12.0))
CF_EXPORT const CFStringRef MyCTFontUIFontDesignCompact;
API_AVAILABLE(ios(13.0))
CF_EXPORT const CFStringRef MyCTFontUIFontDesignCompactRounded;


CF_EXPORT const CFStringRef MyCTFontUIFontDesignDefault;

API_AVAILABLE(ios(13.0))
CF_EXPORT const CFStringRef MyCTFontUIFontDesignMonospaced;
CF_EXPORT const CFStringRef MyCTFontUIFontDesignRounded;

API_AVAILABLE(ios(13.0))
CF_EXPORT const CFStringRef MyCTFontUIFontDesignSerif;

CF_EXPORT const CFStringRef MyCTFontUIFontDesignTrait;

CF_EXPORT Boolean (*__MyCTFontGetLanguageAwareOutsetsFunctionPtr)(CTFontRef font,
                                                                       CGFloat *a,
                                                                       CGFloat *b,
                                                                       CGFloat *c,
                                                                       CGFloat *d);

CF_EXPORT CFCharacterSetRef _Nonnull (*_Nonnull __MyCTFontCopySystemUIFontExcessiveLineHeightCharacterSetFunctionPtr)(void);

CF_EXPORT CTFontDescriptorRef _Nonnull (*_Nonnull __MyCTFontDescriptorCreateWithTextStyleFunctionPtr)(CFStringRef textStyle,
                                                                                                           CFStringRef contentSizeCategory,
                                                                                                           _Nullable CFStringRef locale);

CF_EXPORT CFCharacterSetRef _Nonnull MyCTFontCopySystemUIFontExcessiveLineHeightCharacterSet(void);

CF_EXPORT CTFontDescriptorRef _Nonnull MyCTFontDescriptorCreateWithTextStyle(CFStringRef textStyle,
                                                                                  CFStringRef contentSizeCategory,
                                                                                  _Nullable CFStringRef locale);

CF_EXPORT Boolean MyCTFontGetLanguageAwareOutsets(CTFontRef font,
                                                       CGFloat *a,
                                                       CGFloat *b,
                                                       CGFloat *c,
                                                       CGFloat *d);

CF_ASSUME_NONNULL_END
CF_EXTERN_C_END
CF_IMPLICIT_BRIDGING_DISABLED

#endif /* __CoreText_UIKitPrivate */
