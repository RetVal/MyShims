//
//  _MyTextField.h
//  MyShims
//
//

#ifndef _MyTextField_h
#define _MyTextField_h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSObject(_MyShims_UITextInputController)

+ (void)my_preload;

@end

@interface UITextField(_MyTextField)

+ (void)my_preload;

@end

/// There are some inconsistent behaviors between different versions of iOS.
/// This derived class overrides some methods to keep the behavioral consistency
/// between versions of iOS.
@interface _MyTextField : UITextField

@end

NS_ASSUME_NONNULL_END

#endif
