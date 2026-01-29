//
//  MyLazyFunctionLoader.h
//  Pods
//
//

#ifndef MyLazyFunctionLoader_h
#define MyLazyFunctionLoader_h

#import "metamacros.h"
#import "MyDebuggerSymbol.h"
#import <Foundation/Foundation.h>
#import <CoreFoundation/CoreFoundation.h>

NS_ASSUME_NONNULL_BEGIN

CF_EXTERN_C_BEGIN

/**
 Loads function of given symbol name in given module to a function pointer.
 
 Example:
 
 ```
 float __MyUIAnimationDragCoefficient(void) {
    typedef float UIAnimationDragCoefficient(void);
    static UIAnimationDragCoefficient * kUIAnimationDragCoefficient = NULL;
    MY_LOAD_FUNCTION(UIKitCore, UIAnimationDragCoefficient, &kUIAnimationDragCoefficient);
    return kUIAnimationDragCoefficient();
 }
 ```
 */
#define MY_LOAD_FUNCTION(ModuleName, SymbolName, FunctionPointer) { \
    static dispatch_once_t onceToken; \
    dispatch_once(&onceToken, ^{ \
        __MyLoadSymbol(metamacro_stringify(ModuleName), metamacro_stringify(metamacro_concat(_, SymbolName)), (void **)FunctionPointer);\
    });\
} \

#define MY_LOAD_SYMBOL(ModuleName, SymbolName, SymbolPointer) { \
   static dispatch_once_t onceToken; \
   dispatch_once(&onceToken, ^{ \
       __MyLoadSymbol(metamacro_stringify(ModuleName), metamacro_stringify(metamacro_concat(_, SymbolName)), (void **)SymbolPointer);\
   });\
} \

#define MY_LOAD_OBJC_METHOD(ModuleName, MethodName, FunctionPointer) { \
   static dispatch_once_t onceToken; \
   dispatch_once(&onceToken, ^{ \
       __MyLoadSymbol(metamacro_stringify(ModuleName), metamacro_stringify(MethodName), (void **)FunctionPointer);\
   });\
} \

__attribute__((visibility("hidden")))
CF_EXPORT void __MyLoadSymbol(const char * _Nullable moduleName, const char * _Nullable symbolName, void * _Nullable * _Nullable destinationPointer);

CF_EXTERN_C_END

NS_ASSUME_NONNULL_END

#endif // MyLazyFunctionLoader_h
