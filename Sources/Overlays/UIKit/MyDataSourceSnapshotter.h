//
//  MyDataSourceSnapshotter.h
//  MyShims
//
//

#ifndef MyDataSourceSnapshotter_h
#define MyDataSourceSnapshotter_h

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MyDataSourceSnapshotter : NSObject

- (nonnull instancetype)init NS_DESIGNATED_INITIALIZER;

- (nonnull instancetype)initWithSectionCounts:(nonnull NSArray<NSNumber *> *)sectionCounts NS_DESIGNATED_INITIALIZER;

- (NSInteger)numberOfItemsInSection:(NSInteger)section;
- (NSInteger)numberOfSections;
- (NSInteger)numberOfItems;

- (BOOL)indexPathIsSectionAppendingInsert:(nullable NSIndexPath *)indexPath;
- (NSInteger)globalIndexForIndexPath:(nullable NSIndexPath *)indexPath;
- (NSInteger)globalIndexForItemAtIndexPath:(nullable NSIndexPath *)indexPath;
- (NSInteger)globalIndexForSection:(NSInteger)section item:(NSInteger)item;
- (nullable NSIndexPath *)indexPathForAppendingInsertInSection:(NSInteger)section;
- (NSRange)rangeForSection:(NSInteger)section;

- (nullable NSIndexPath *)indexPathForGlobalIndex:(NSInteger)globalIndex;
- (NSInteger)numberOfItemsBeforeSection:(NSInteger)section;
- (NSInteger)sectionForGlobalIndex:(NSInteger)globalIndex;

- (NSInteger)indexPathItemForGlobalIndex:(NSInteger)globalIndex
                                 section:(NSInteger *_Nullable)section;

- (BOOL)_deleteSection:(NSInteger)section;
- (BOOL)_decrementSectionCount:(NSInteger)sectionCount;
- (BOOL)_insertSection:(NSInteger)section withInitialCount:(NSInteger)count;
- (BOOL)_incrementSectionCount:(NSInteger)sectionCount;
- (BOOL)_decrementSectionCount:(NSInteger)sectionCount byCount:(NSInteger)count;
- (BOOL)_incrementSectionCount:(NSInteger)sectionCount byCount:(NSInteger)count;
- (void)_recomputeRangeLocations;

- (nonnull instancetype)snapshot;

@end

NS_ASSUME_NONNULL_END

#endif /* MyDataSourceSnapshotter_h */
