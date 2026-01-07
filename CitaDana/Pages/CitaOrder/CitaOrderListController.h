//
//  CitaOrderListController.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/20.
//

#import <UIKit/UIKit.h>
#import <GKPageScrollView/GKPageScrollView.h>
#import <GKPageSmoothView/GKPageSmoothView.h>

NS_ASSUME_NONNULL_BEGIN

@interface CitaOrderListController : UIViewController<GKPageListViewDelegate,GKPageSmoothListViewDelegate>

- (instancetype)initWithOrderType:(NSString *)type;

@end

NS_ASSUME_NONNULL_END
