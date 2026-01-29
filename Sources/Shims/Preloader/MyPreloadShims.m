#import "MyPreloadShims.h"

// Forward declarations of the preload functions in other files.

extern void __MyShims_preload_initWithFrame(void);
extern void __MyShims_preload_UIUpdateSequenceInsertItem(void);
extern void __MyShims_preload_UIUpdateSequenceCATransactionCommitItem(void);
extern void __MyShims_preload_UIUpdateCycleUnregisterIdleObserver(void);
extern void __MyShims_preload_UIUpdateCycleRegisterIdleObserver(void);
extern void __MyShims_preload_UIUpdateCycleEnabled(void);
extern void __MyShims_preload_CAFrameRateRangeDefault(void);
extern void __MyShims_preload_DrawConicGradient(void);
extern void __MyShims_preload_CGContextSetBaseCTM(void);
#if TARGET_OS_SIMULATOR

extern void __MyShims_preload_UIKit_AnimationDragCoefficient(void);

#endif

void MyPreloadShims(void) {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        __MyShims_preload_initWithFrame();
        __MyShims_preload_UIUpdateSequenceInsertItem();
        __MyShims_preload_UIUpdateSequenceCATransactionCommitItem();
        __MyShims_preload_UIUpdateCycleUnregisterIdleObserver();
        __MyShims_preload_UIUpdateCycleRegisterIdleObserver();
        __MyShims_preload_UIUpdateCycleEnabled();
        __MyShims_preload_CAFrameRateRangeDefault();
        __MyShims_preload_DrawConicGradient();
        __MyShims_preload_CGContextSetBaseCTM();
#if TARGET_OS_SIMULATOR
        __MyShims_preload_UIKit_AnimationDragCoefficient();
#endif
    });
}
