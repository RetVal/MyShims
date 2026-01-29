//
//  __Foundation_BridgeOverheadLess.m
//  MyShims
//

#import "__Foundation_BridgeOverheadLess.h"

@implementation NSAttributedString(MyBridgeOverheadLess)

- (instancetype)initWithString:(NSString *)str
                  cfAttributes:(CFDictionaryRef)attrs {
    return [self initWithString: str attributes: (__bridge NSDictionary *)attrs];
}

@end
