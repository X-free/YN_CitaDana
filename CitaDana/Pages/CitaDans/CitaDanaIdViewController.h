//
//  CitaDanaIdViewController.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import "CDBaseViewController.h"
#import <Masonry/Masonry.h>

NS_ASSUME_NONNULL_BEGIN

@class CitaDasListItem;

@interface CitaDanaIdViewController : CDBaseViewController
@property (weak, nonatomic) IBOutlet UIImageView *citaInfo;

@property (nonatomic, copy) NSString *told;

@property (nonatomic, strong) NSDictionary *citaDic;

@property (weak, nonatomic) IBOutlet UIButton *citaNext;

@property (weak, nonatomic) IBOutlet UIScrollView *citaScrollView;

@property (nonatomic, copy) NSString *planting;

- (void)citaConfirmShow:(NSString *)melon pink:(NSArray <NSDictionary *> *)pink;

@property (nonatomic, strong) NSMutableDictionary *running;

- (void)citaDanaContentUpdata;

@property (nonatomic, copy) NSString *irish;


@property (nonatomic, strong) CitaDasListItem *gcview;

@end

NS_ASSUME_NONNULL_END
