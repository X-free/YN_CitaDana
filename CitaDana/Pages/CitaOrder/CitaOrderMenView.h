//
//  CitaOrderMenView.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/22.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^CitaMenuBlock)(NSInteger);

@interface CitaOrderMenView : UIView


@property (weak, nonatomic) IBOutlet UIStackView *citaStack;

@property (weak, nonatomic) IBOutlet UIButton *citaProgress;

@property (nonatomic, strong) UIButton *citaMenB;

@property (nonatomic, copy) CitaMenuBlock menuBlock;

@end

NS_ASSUME_NONNULL_END
