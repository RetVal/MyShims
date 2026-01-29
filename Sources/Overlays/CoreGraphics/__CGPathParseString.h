//
//  __CGPathParseString.h
//  MyShims
//
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CoreGraphics.h>

NS_ASSUME_NONNULL_BEGIN

BOOL __CGPathParseString(CGMutablePathRef path, const char *utf8CString, const NSInteger length);

NS_ASSUME_NONNULL_END
