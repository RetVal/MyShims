//
//  MyLazyFunctionLoader.m
//  MyShims
//

#import "MyLazyFunctionLoader.h"

void __MyLoadSymbol(const char *moduleName, const char *symbolName, void **destinationPointer) {
    if (destinationPointer == NULL) {
        return;
    }
    
    MyDebuggerSymbolHandle handle = NULL;
    handle = MyDebuggerOpenMachO(moduleName);
    *destinationPointer = MyDebuggerFindSymbol(handle, symbolName);
    MyDebuggerCloseHandle(handle);
}
