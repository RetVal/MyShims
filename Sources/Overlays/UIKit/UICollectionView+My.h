//
//  UICollectionView+My.h
//  MyShims
//
//

#ifndef UICollectionView_MyShims_h
#define UICollectionView_MyShims_h

NS_ASSUME_NONNULL_BEGIN

@interface UICollectionReusableView (My)

- (BOOL)my_shouldConstrainWidth;

- (BOOL)my_shouldConstrainHeight;

@end

@interface MyCollectionViewUnexpectedReusableView: UICollectionReusableView

@property (nonatomic, copy, nonnull) NSString *elementKind;

+ (void)my_preload;

- (nonnull instancetype)initWithElementKind:(nonnull NSString *)kind;

@end

@interface UICollectionView (MyCell)

+ (void)my_preload;

@end

NS_ASSUME_NONNULL_END

#endif /* UICollectionView_MyShims_h */
