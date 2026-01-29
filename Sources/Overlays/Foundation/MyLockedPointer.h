//
//  MyLockedPointer.h
//  MyShims
//
//

#import <CoreFoundation/CoreFoundation.h>
#import <CoreGraphics/CoreGraphics.h>
#import <os/lock.h>

CF_ASSUME_NONNULL_BEGIN

#pragma mark - Interface

#define MY_LOCK_S os_unfair_lock

typedef MY_LOCK_S * MY_LOCK_T;

#define MY_LOCK_LOCK(lock) os_unfair_lock_lock(lock)

#define MY_LOCK_TRYLOCK(lock) (os_unfair_lock_trylock(lock) == true)

#define MY_LOCK_UNLOCK(lock) os_unfair_lock_unlock(lock)

#define MY_LOCK_INIT(lock) *lock = OS_UNFAIR_LOCK_INIT

#define MY_LOCK_DESTROY(lock)

typedef struct MyLockedPointerData {

    MY_LOCK_S lock;

    uint32_t offset;

} MyLockedPointerData;

typedef MyLockedPointerData * MyLockedPointer CF_TYPED_EXTENSIBLE_ENUM;

CF_INLINE
MyLockedPointer MyLockedPointerCreate(size_t size, size_t alignmentMask) CF_REFINED_FOR_SWIFT;

CF_INLINE
void MyLockedPointerDestroy(MyLockedPointer pointer) CF_REFINED_FOR_SWIFT;

CF_INLINE
void MyLockedPointerLock(MyLockedPointer pointer) CF_REFINED_FOR_SWIFT;

CF_INLINE
BOOL MyLockedPointerTrylock(MyLockedPointer pointer) CF_REFINED_FOR_SWIFT;

CF_INLINE
void MyLockedPointerUnlock(MyLockedPointer pointer) CF_REFINED_FOR_SWIFT;

CF_INLINE
void * MyLockedPointerGetTrailingContents(MyLockedPointer pointer) CF_REFINED_FOR_SWIFT;

#pragma mark - Implementations

CF_INLINE
MyLockedPointer MyLockedPointerCreate(size_t size, size_t alignmentMask) {
    // MemoryLayout._roundingUpToAlignment
    size_t leadingSize = size == 0
        ? sizeof(MyLockedPointerData)
        : (~alignmentMask & (alignmentMask + sizeof(MyLockedPointerData)));
    size_t mallocSize = size + leadingSize;
    MyLockedPointer ptr = (MyLockedPointer)malloc(mallocSize);
    
    if (!ptr) {
        abort();
    }
    
    MY_LOCK_INIT(&ptr->lock);
    ptr->offset = (uint32_t)leadingSize;
    
    return ptr;
}

CF_INLINE
void MyLockedPointerDestroy(MyLockedPointer pointer) {
    MY_LOCK_DESTROY(&pointer->lock);
    free(pointer);
}

CF_INLINE
void MyLockedPointerLock(MyLockedPointer pointer) {
    MY_LOCK_LOCK(&pointer->lock);
}

CF_INLINE
BOOL MyLockedPointerTrylock(MyLockedPointer pointer) {
    return MY_LOCK_TRYLOCK(&pointer->lock);
}

CF_INLINE
void MyLockedPointerUnlock(MyLockedPointer pointer) {
    MY_LOCK_UNLOCK(&pointer->lock);
}

CF_INLINE
void * MyLockedPointerGetTrailingContents(MyLockedPointer pointer) {
    return (void *)((uintptr_t)pointer + (uintptr_t)pointer->offset);
}

CF_ASSUME_NONNULL_END
