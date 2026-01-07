//
//  CDCusProgressController.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

#import "CDBaseViewController.h"

NS_ASSUME_NONNULL_BEGIN

@interface CDCusProgressController : CDBaseViewController

@property (nonatomic, copy) NSString *told;

@property (nonatomic, strong) NSDictionary *citaDic;

@property (weak, nonatomic) IBOutlet UIButton *citaNext;


@end

NS_ASSUME_NONNULL_END
