//
//  __Foundation_BridgeOverheadLess.h
//  Pods
//
//

#ifndef __Foundation_BridgeOverheadLess_h
#define __Foundation_BridgeOverheadLess_h

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSAttributedString(MyBridgeOverheadLess)

- (instancetype)initWithString:(NSString *)str cfAttributes:(CFDictionaryRef)attrs;

- (void)enumerateCFAttributesInRange:(NSRange)enumerationRange options:(NSAttributedStringEnumerationOptions)opts usingBlock:(void (NS_NOESCAPE ^)(CFDictionaryRef attrs, NSRange range, BOOL *stop))block;

@end

@interface NSMutableAttributedString(MyBridgeOverheadLess)

- (void)my_addCFAttributes:(CFDictionaryRef)attrs range:(NSRange)range;

@end

NS_ASSUME_NONNULL_END

#endif /* __Foundation_BridgeOverheadLess_h */
