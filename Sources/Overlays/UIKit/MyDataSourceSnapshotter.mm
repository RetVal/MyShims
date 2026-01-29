//
//  MyDataSourceSnapshotter.m
//  MyShims
//

#import "MyDataSourceSnapshotter.h"
#include <vector>

@interface MyDataSourceSnapshotter () {
@private
    std::vector<NSRange> _sectionRanges;
}
@end

@implementation MyDataSourceSnapshotter

- (instancetype)init {
    if (self = [super init]) {
    }
    return self;
}

- (instancetype)initWithSectionCounts:(NSArray<NSNumber *> *)sectionCounts {
    if (self = [super init]) {
        NSInteger count = [sectionCounts count];
        if (count > 0) {
            _sectionRanges.resize(count, {0, 0});
            for (NSInteger idx = 0; idx < count; idx++) {
                NSRange *range = (&_sectionRanges[idx]);
                range->length = [sectionCounts[idx] integerValue];
            }
            [self _recomputeRangeLocations];
        }
    }
    return self;
}

- (void)dealloc {
    _sectionRanges.clear();
}

- (NSString *)description {
    NSMutableString *desc = [NSMutableString stringWithFormat:@"[%@ - %p:", NSStringFromClass([self class]), self];
    const NSUInteger count = _sectionRanges.size();
    for (NSInteger idx = 0; idx < count; idx++) {
        NSRange range = _sectionRanges[idx];
        [desc appendFormat:@"(%@:%@)", @(range.location), @(range.length)];
        if (idx + 1 < count) {
            [desc appendString:@","];
        }
    }
    [desc appendString:@"]"];
    return desc;
}

- (NSInteger)numberOfItems {
    if (_sectionRanges.empty()) {
        return 0;
    }
    NSInteger numItems = 0;
    const NSUInteger _sectionCount = _sectionRanges.size();
    for (NSInteger idx = 0; idx < _sectionCount; idx++) {
        numItems += _sectionRanges[idx].length;
    }
    return numItems;
}

- (NSInteger)numberOfSections {
    return _sectionRanges.size();
}

- (NSInteger)numberOfItemsInSection:(NSInteger)section {
    if (section < 0) {
        return NO;
    }
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (section < _sectionCount) {
        return _sectionRanges[section].length;
    }
    return 0;
}

- (NSInteger)numberOfItemsBeforeSection:(NSInteger)section {
    if (section < 0) {
        return NO;
    }
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (section < _sectionCount) {
        return _sectionRanges[section].location;
    }
    return 0;
}

- (NSInteger)indexPathItemForGlobalIndex:(NSInteger)globalIndex
                                 section:(NSInteger *_Nullable)sectionPtr {
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount != 0) {
        for (NSInteger section = 0; section < _sectionCount; section++) {
            NSRange range = _sectionRanges[section];
            if (!NSLocationInRange(globalIndex, range)) {
                continue;
            }
            NSInteger item = globalIndex - range.location;
            if (sectionPtr) {
                *sectionPtr = section;
            }
            return item;
        }
    }
    if (sectionPtr) {
        *sectionPtr = NSNotFound;
    }
    return NSNotFound;
}

- (NSIndexPath *)indexPathForGlobalIndex:(NSInteger)globalIndex {
    NSInteger section = NSNotFound;
    NSInteger item = [self indexPathItemForGlobalIndex:globalIndex section:&section];
    if (section == NSNotFound || item == NSNotFound) {
        return nil;
    }
    NSIndexPath *indexPath = [NSIndexPath indexPathForItem:item inSection:section];
    return indexPath;
}

- (NSInteger)globalIndexForIndexPath:(NSIndexPath *)indexPath {
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (indexPath != nil && _sectionCount != 0 && indexPath.section < _sectionCount) {
        NSRange range = _sectionRanges[indexPath.section];
        if (indexPath.item < range.length) {
            return range.location + indexPath.item;
        }
    }
    return NSNotFound;
}

- (NSInteger)globalIndexForItemAtIndexPath:(NSIndexPath *)indexPath {
    return [self globalIndexForIndexPath:indexPath];
}

- (NSInteger)globalIndexForSection:(NSInteger)section item:(NSInteger)item {
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount != 0 && section < _sectionCount) {
        NSRange range = _sectionRanges[section];
        if (item < range.length) {
            return range.location + item;
        }
    }
    return NSNotFound;
}

- (NSRange)rangeForSection:(NSInteger)section {
    const NSUInteger _sectionCount = _sectionRanges.size();
    return _sectionCount > section ? _sectionRanges[section] : NSMakeRange(NSNotFound, 0);
}

- (NSInteger)sectionForGlobalIndex:(NSInteger)globalIndex {
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount != 0) {
        for (NSInteger section = 0; section < _sectionCount; section++) {
            NSRange range = _sectionRanges[section];
            if (!NSLocationInRange(globalIndex, range)) {
                continue;
            }
            return section;
        }
    }
    return NSNotFound;
}

- (BOOL)isEqual:(id)object {
    if (self == object) {
        return YES;
    }
    return NO;
}

- (BOOL)indexPathIsSectionAppendingInsert:(NSIndexPath *)indexPath {
    if (indexPath != nil) {
        NSInteger section = indexPath.section;
        return section < [self numberOfSections] && [self numberOfItemsInSection:section] == indexPath.item;
    }
    return NO;
}

- (NSIndexPath *)indexPathForAppendingInsertInSection:(NSInteger)section {
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (section > 0 && _sectionCount > section) {
        return [NSIndexPath indexPathForItem:[self numberOfItemsInSection:section] inSection:section];
    }
    return nil;
}

- (instancetype)copyWithZone:(NSZone *)zone {
    MyDataSourceSnapshotter *snapshotter = [[MyDataSourceSnapshotter alloc] init];
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount > 0) {
        snapshotter->_sectionRanges = _sectionRanges;
    }
    return snapshotter;
}

- (instancetype)snapshot {
    return [self copy];
}

- (BOOL)_decrementSectionCount:(NSInteger)section {
    return [self _decrementSectionCount:section byCount:1];
}

- (BOOL)_decrementSectionCount:(NSInteger)section byCount:(NSInteger)count {
    if (section < 0) {
        return NO;
    }
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (section < _sectionCount) {
        NSInteger length = (&_sectionRanges[section])->length - count;
        if (length < 0) {
            return NO;
        }
        (&_sectionRanges[section])->length = length;
        [self _recomputeRangeLocations];
        return YES;
    }
    return NO;
}

- (BOOL)_deleteSection:(NSInteger)section {
    if (section < 0) {
        return NO;
    }
    NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount > 0 && _sectionCount > section) {
        _sectionCount -= 1;
        if (_sectionCount >= section) {
            _sectionRanges.erase(_sectionRanges.begin() + section);
            [self _recomputeRangeLocations];
        } else {
            _sectionRanges.clear();
        }
        return YES;
    }
    return NO;
}

- (BOOL)_incrementSectionCount:(NSInteger)section {
    return [self _incrementSectionCount:section byCount:1];
}

- (BOOL)_incrementSectionCount:(NSInteger)section byCount:(NSInteger)count {
    if (section < 0) {
        return NO;
    }
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount > section) {
        (&_sectionRanges[section])->length += count;
        [self _recomputeRangeLocations];
        return YES;
    }
    return NO;
}

- (BOOL)_insertSection:(NSInteger)section withInitialCount:(NSInteger)initCount {
    if (section < 0) {
        return NO;
    }
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount < section) {
        return NO;
    }
    NSUInteger loc = NSNotFound;
    if (_sectionCount == 0 || initCount == 0) {
        loc = section == 0 ? 0 : NSMaxRange(*(_sectionRanges.begin() + section - 1));
    } else if (section == _sectionCount && _sectionCount > 0) {
        loc = NSMaxRange(*(_sectionRanges.begin() + section - 1));
    }
    _sectionRanges.insert(_sectionRanges.begin() + section, {loc, static_cast<NSUInteger>(initCount)});
    if (loc == NSNotFound) {
        [self _recomputeRangeLocations];
    }
    return YES;
}

- (void)_recomputeRangeLocations {
    const NSUInteger _sectionCount = _sectionRanges.size();
    if (_sectionCount <= 0) {
        return;
    }
    NSInteger newLocation = 0;
    for (NSInteger idx = 0; idx < _sectionCount; idx++) {
        _sectionRanges[idx].location = newLocation;
        newLocation += _sectionRanges[idx].length;
    }
}

@end
