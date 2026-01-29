//
//  UIUpdateCycle.m
//  MyShims
//
//

#import "UIUpdateCycle.h"
#import "MyLazyFunctionLoader.h"

void * __MyShims_preload_UIUpdateCycleEnabled(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_FUNCTION(UIKitCore, _UIUpdateCycleEnabled, &kFunctionPtr);
    return kFunctionPtr;
}

BOOL _MyShims_UIUpdateCycleEnabled(void) {
    typedef BOOL Func(void);
    Func *kFunctionPtr = (Func *)__MyShims_preload_UIUpdateCycleEnabled();
    if (kFunctionPtr != NULL) {
        return kFunctionPtr();
    }
    return NO;
}

void * __MyShims_preload_UIUpdateCycleRegisterIdleObserver(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_FUNCTION(UIKitCore, _UIUpdateCycleRegisterIdleObserver, &kFunctionPtr);
    return kFunctionPtr;
}

void _MyShims_UIUpdateCycleRegisterIdleObserver(id<_MyShims_UIUpdateCycleIdleObserver> observer) {
    typedef BOOL Func(id<_MyShims_UIUpdateCycleIdleObserver>);
    Func *kFunctionPtr = (Func *)__MyShims_preload_UIUpdateCycleRegisterIdleObserver();
    if (kFunctionPtr != NULL) {
        kFunctionPtr(observer);
    }
}

void * __MyShims_preload_UIUpdateCycleUnregisterIdleObserver(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_FUNCTION(UIKitCore, _UIUpdateCycleUnregisterIdleObserver, &kFunctionPtr);
    return kFunctionPtr;
}

void _MyShims_UIUpdateCycleUnregisterIdleObserver(id<_MyShims_UIUpdateCycleIdleObserver> observer) {
    typedef BOOL Func(id<_MyShims_UIUpdateCycleIdleObserver>);
    Func *kFunctionPtr = (Func *)__MyShims_preload_UIUpdateCycleUnregisterIdleObserver();
    if (kFunctionPtr != NULL) {
        kFunctionPtr(observer);
    }
}

void * __MyShims_preload_UIUpdateSequenceCATransactionCommitItem(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_SYMBOL(UIKitCore, _UIUpdateSequenceCATransactionCommitItem, &kFunctionPtr);
    return kFunctionPtr;
}

_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceCATransactionCommitItem(void) {
    _MyShims_UIUpdateSequence *Item = (_MyShims_UIUpdateSequence *)__MyShims_preload_UIUpdateSequenceCATransactionCommitItem();
    return *Item;
}

void * __MyShims_preload_UIUpdateSequenceInsertItem(void) {
    static void *kFunctionPtr = NULL;
    MY_LOAD_FUNCTION(UIKitCore, _UIUpdateSequenceInsertItem, &kFunctionPtr);
    return kFunctionPtr;
}

#if DEBUG
_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceScheduledItem(void) {
    static _MyShims_UIUpdateSequence *Item = NULL;
    MY_LOAD_SYMBOL(UIKitCore, _UIUpdateSequenceScheduledItem, &Item);
    return *Item;
}

_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceHIDEventsItem(void) {
    static _MyShims_UIUpdateSequence *Item = NULL;
    MY_LOAD_SYMBOL(UIKitCore, _UIUpdateSequenceHIDEventsItem, &Item);
    return *Item;
}

_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceAnimationsItem(void) {
    static _MyShims_UIUpdateSequence *Item = NULL;
    MY_LOAD_SYMBOL(UIKitCore, _UIUpdateSequenceAnimationsItem, &Item);
    return *Item;
}

_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceDoneItem(void) {
    static _MyShims_UIUpdateSequence *Item = NULL;
    MY_LOAD_SYMBOL(UIKitCore, _UIUpdateSequenceDoneItem, &Item);
    return *Item;
}
#endif // DEBUG

uint64_t _MyShims_UIUpdateSequenceInsertItem(_MyShims_UIUpdateSequenceItem endItem,
                                             uint32_t flag1,
                                             const char * name,
                                             uint32_t flag2,
                                             uint32_t flag3,
                                             _MyShims_UIUpdateSeuqenceItemCallback callback) {
    typedef uint64_t Func(_MyShims_UIUpdateSequenceItem endItem,
                          uint32_t flag1,
                          const char * name,
                          uint32_t flag2,
                          uint32_t flag3,
                          _MyShims_UIUpdateSeuqenceItemCallback callback);
    Func *kFunctionPtr = (Func *)__MyShims_preload_UIUpdateSequenceInsertItem();
    if (kFunctionPtr != NULL) {
        return kFunctionPtr(endItem, flag1, name, flag2, flag3, callback);
    }
    return NSNotFound;
}
