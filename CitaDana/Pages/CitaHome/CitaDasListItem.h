//
//  CitaDasListItem.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CitaDasListItem : UIControl

@property (weak, nonatomic) IBOutlet UIImageView *cicon;

@property (weak, nonatomic) IBOutlet UILabel *clbel;

@property (weak, nonatomic) IBOutlet UIView *cgress;

@property (weak, nonatomic) IBOutlet UILabel *cgresslbl;

@property (nonatomic, strong) UIView *gressView;

@property (nonatomic, strong) NSDictionary *lea;

@property (weak, nonatomic) IBOutlet UIImageView *citasttus;


@end

NS_ASSUME_NONNULL_END
