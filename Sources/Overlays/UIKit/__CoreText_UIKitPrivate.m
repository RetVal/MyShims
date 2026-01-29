//
//  __CoreText_UIKitPrivate.m
//  MyShims
//

#import "__CoreText_UIKitPrivate.h"
#include "MyDebuggerSymbol.h"
#include <CoreFoundation/CoreFoundation.h>

const CFStringRef MyCTUIFontTextStyleBody = CFSTR("UICTFontTextStyleBody");
const CFStringRef MyCTUIFontTextStyleCallout = CFSTR("UICTFontTextStyleCallout");
const CFStringRef MyCTUIFontTextStyleCaption1 = CFSTR("UICTFontTextStyleCaption1");
const CFStringRef MyCTUIFontTextStyleCaption2 = CFSTR("UICTFontTextStyleCaption2");
const CFStringRef MyCTUIFontTextStyleEmphasizedBody = CFSTR("UICTFontTextStyleEmphasizedBody");
const CFStringRef MyCTUIFontTextStyleFootnote = CFSTR("UICTFontTextStyleFootnote");
const CFStringRef MyCTUIFontTextStyleFootnote1 = CFSTR("UICTFontTextStyleFootnote1");
const CFStringRef MyCTUIFontTextStyleFootnote2 = CFSTR("UICTFontTextStyleFootnote2");
const CFStringRef MyCTUIFontTextStyleHeadline = CFSTR("UICTFontTextStyleHeadline");
const CFStringRef MyCTUIFontTextStyleHeadline1 = CFSTR("UICTFontTextStyleHeadline1");
const CFStringRef MyCTUIFontTextStyleHeadline2 = CFSTR("UICTFontTextStyleHeadline2");
const CFStringRef MyCTUIFontTextStyleHeadline3 = CFSTR("UICTFontTextStyleHeadline3");
const CFStringRef MyCTUIFontTextStyleItalicBody = CFSTR("UICTFontTextStyleItalicBody");
const CFStringRef MyCTUIFontTextStyleSection1 = CFSTR("UICTFontTextStyleSection1");
const CFStringRef MyCTUIFontTextStyleSection2 = CFSTR("UICTFontTextStyleSection2");
const CFStringRef MyCTUIFontTextStyleSection3 = CFSTR("UICTFontTextStyleSection3");
const CFStringRef MyCTUIFontTextStyleShortBody = CFSTR("UICTFontTextStyleShortBody");
const CFStringRef MyCTUIFontTextStyleShortCaption1 = CFSTR("UICTFontTextStyleShortCaption1");
const CFStringRef MyCTUIFontTextStyleShortFootnote = CFSTR("UICTFontTextStyleShortFootnote");
const CFStringRef MyCTUIFontTextStyleShortHeadline = CFSTR("UICTFontTextStyleShortHeadline");
const CFStringRef MyCTUIFontTextStyleShortSubhead = CFSTR("UICTFontTextStyleShortSubhead");
const CFStringRef MyCTUIFontTextStyleSubhead = CFSTR("UICTFontTextStyleSubhead");
const CFStringRef MyCTUIFontTextStyleSubhead1 = CFSTR("UICTFontTextStyleSubhead1");
const CFStringRef MyCTUIFontTextStyleSubhead2 = CFSTR("UICTFontTextStyleSubhead2");
const CFStringRef MyCTUIFontTextStyleSubtitle1 = CFSTR("UICTFontTextStyleSubtitle1");
const CFStringRef MyCTUIFontTextStyleSubtitle2 = CFSTR("UICTFontTextStyleSubtitle2");
const CFStringRef MyCTUIFontTextStyleSubtitle3 = CFSTR("UICTFontTextStyleSubtitle3");
const CFStringRef MyCTUIFontTextStyleTallBody = CFSTR("UICTFontTextStyleTallBody");

API_AVAILABLE(ios(11.0))
const CFStringRef MyCTUIFontTextStyleTitle0 = CFSTR("UICTFontTextStyleTitle0");
const CFStringRef MyCTUIFontTextStyleTitle1 = CFSTR("UICTFontTextStyleTitle1");
const CFStringRef MyCTUIFontTextStyleTitle2 = CFSTR("UICTFontTextStyleTitle2");
const CFStringRef MyCTUIFontTextStyleTitle3 = CFSTR("UICTFontTextStyleTitle3");
const CFStringRef MyCTUIFontTextStyleTitle4 = CFSTR("UICTFontTextStyleTitle4");

const CFStringRef MyCTFontUIFontDesignAlternate = CFSTR("NSCTFontUIFontDesignCompact");
API_AVAILABLE(ios(12.0))
const CFStringRef MyCTFontUIFontDesignCompact = CFSTR("NSCTFontUIFontDesignCompact");
API_AVAILABLE(ios(13.0))
const CFStringRef MyCTFontUIFontDesignCompactRounded = CFSTR("NSCTFontUIFontDesignCompactRounded");

const CFStringRef MyCTFontUIFontDesignDefault = CFSTR("NSCTFontUIFontDesignDefault");

API_AVAILABLE(ios(13.0))
const CFStringRef MyCTFontUIFontDesignMonospaced = CFSTR("NSCTFontUIFontDesignMonospaced");
const CFStringRef MyCTFontUIFontDesignRounded = CFSTR("NSCTFontUIFontDesignRounded");

API_AVAILABLE(ios(13.0))
const CFStringRef MyCTFontUIFontDesignSerif = CFSTR("NSCTFontUIFontDesignSerif");
const CFStringRef MyCTFontUIFontDesignTrait = CFSTR("NSCTFontUIFontDesignTrait");

Boolean (*__MyCTFontGetLanguageAwareOutsetsFunctionPtr)(CTFontRef font,
                                                             CGFloat *a,
                                                             CGFloat *b,
                                                             CGFloat *c,
                                                             CGFloat *d);

CFCharacterSetRef _Nonnull (*_Nonnull __MyCTFontCopySystemUIFontExcessiveLineHeightCharacterSetFunctionPtr)(void);

CTFontDescriptorRef _Nonnull (*_Nonnull __MyCTFontDescriptorCreateWithTextStyleFunctionPtr)(CFStringRef textStyle,
                                                                                                 CFStringRef contentSizeCategory,
                                                                                                 _Nullable CFStringRef locale);

CF_EXPORT CFCharacterSetRef _Nonnull MyCTFontCopySystemUIFontExcessiveLineHeightCharacterSet(void) {
    return __MyCTFontCopySystemUIFontExcessiveLineHeightCharacterSetFunctionPtr();
}

CF_EXPORT CTFontDescriptorRef _Nonnull MyCTFontDescriptorCreateWithTextStyle(CFStringRef textStyle,
                                                                                  CFStringRef contentSizeCategory,
                                                                                  _Nullable CFStringRef locale) {
    return __MyCTFontDescriptorCreateWithTextStyleFunctionPtr(textStyle, contentSizeCategory, locale);
}

CF_EXPORT Boolean MyCTFontGetLanguageAwareOutsets(CTFontRef font,
                                                       CGFloat *a,
                                                       CGFloat *b,
                                                       CGFloat *c,
                                                       CGFloat *d) {
    return __MyCTFontGetLanguageAwareOutsetsFunctionPtr(font, a, b, c, d);
}
