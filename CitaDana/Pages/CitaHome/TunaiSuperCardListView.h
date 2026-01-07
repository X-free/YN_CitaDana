//
//  TunaiSuperCardListView.h
//  CitaDana
//
//  Created by Flyer Free on 2025/10/15.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^TunaiSuperCardBlock)(NSString *);

@interface TunaiSuperCardListView : UIView<UICollectionViewDelegate, UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView *citaCollection;

@property (nonatomic, strong) NSArray <NSDictionary *> *citas;

@property (nonatomic, copy) TunaiSuperCardBlock cardBlock;

@end


NS_ASSUME_NONNULL_END
