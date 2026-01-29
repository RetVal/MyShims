//
//  MyDebuggerSymbol.h
//  MyShims
//
//

#ifndef MyDebuggerSymbol_h
#define MyDebuggerSymbol_h

#include <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef struct __MyDebuggerSymbolHandle *MyDebuggerSymbolHandle;

FOUNDATION_EXPORT
MyDebuggerSymbolHandle _Nullable MyDebuggerOpenMachO(const char * _Nullable name);

FOUNDATION_EXPORT
void * _Nullable MyDebuggerFindSymbol(MyDebuggerSymbolHandle _Nullable handle,
                                           const char * _Nullable symbol_name);

FOUNDATION_EXPORT
void MyDebuggerCloseHandle(MyDebuggerSymbolHandle _Nullable handle);

NS_ASSUME_NONNULL_END

#endif /* MyDebuggerSymbol_h */
