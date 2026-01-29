//
//  UIUpdateCycle.h
//  MyShims
//
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(16.0))
@protocol _MyShims_UIUpdateCycleIdleObserver <NSObject>
@end

API_AVAILABLE(ios(16.0))
typedef const void * _Nonnull * _Nonnull _MyShims_UIUpdateSequence;

API_AVAILABLE(ios(16.0))
typedef const void * _Nonnull _MyShims_UIUpdateSequenceItem;

API_AVAILABLE(ios(16.0))
typedef struct __MyShims_UIUpdateTiming {
    unsigned long long m0;
    unsigned long long m1;
    unsigned long long m2;
} _MyShims_UIUpdateTiming;

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
BOOL _MyShims_UIUpdateCycleEnabled(void);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
void _MyShims_UIUpdateCycleRegisterIdleObserver(id<_MyShims_UIUpdateCycleIdleObserver> observer);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
void _MyShims_UIUpdateCycleUnregisterIdleObserver(id<_MyShims_UIUpdateCycleIdleObserver> observer);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceCATransactionCommitItem(void);

#if DEBUG

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceScheduledItem(void);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceHIDEventsItem(void);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceAnimationsItem(void);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
_MyShims_UIUpdateSequence _MyShims_UIUpdateSequenceDoneItem(void);

#endif // DEBUG

API_AVAILABLE(ios(16.0))
typedef void (^_MyShims_UIUpdateSeuqenceItemCallbackCompletionHandler) (void);

API_AVAILABLE(ios(16.0))
typedef void (^_MyShims_UIUpdateSeuqenceItemCallback) (_MyShims_UIUpdateSeuqenceItemCallbackCompletionHandler _Nullable,
                                                       void *,
                                                       float /* CACurrentMediaTime() */,
                                                       const _MyShims_UIUpdateTiming *);

FOUNDATION_EXTERN
API_AVAILABLE(ios(16.0))
uint64_t _MyShims_UIUpdateSequenceInsertItem(_MyShims_UIUpdateSequenceItem lastItem,
                                             uint32_t flag1,
                                             const char * name,
                                             uint32_t flag2,
                                             uint32_t flag3,
                                             _MyShims_UIUpdateSeuqenceItemCallback callback);

NS_ASSUME_NONNULL_END
