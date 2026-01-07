//
//  CitaCouponsPopView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/10/29.
//

#import "CitaCouponsPopView.h"
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>

@implementation CitaCouponsPopView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        [self configProperty];
        
        CGFloat scroa = UIScreen.mainScreen.bounds.size.width/375.0;
        
        NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

        UIImageView *popexitbg = [UIImageView new];
        popexitbg.userInteractionEnabled = YES;
        popexitbg.image = [UIImage imageNamed:@"couponspopbg"];
        [self addSubview:popexitbg];
        [popexitbg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
        
        UILabel *citaLbel = [UILabel new];
        citaLbel.text = @"Get coupons";
        citaLbel.font = [UIFont boldSystemFontOfSize:18 * scroa];
        [popexitbg addSubview:citaLbel];
        citaLbel.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1];
        [citaLbel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(12 * scroa);
            make.centerX.equalTo(popexitbg);
        }];
        
        UILabel *citaDee = [UILabel new];
        citaDee.text = @"Congratulations！！";
        citaDee.numberOfLines = 0;
        citaDee.textAlignment = NSTextAlignmentLeft;
        citaDee.font = [UIFont systemFontOfSize:16 * scroa];
        [popexitbg addSubview:citaDee];
        citaDee.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1];
        [citaDee mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaLbel.mas_bottom).offset(12 * scroa);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        
        UIImageView *coupons = [UIImageView new];
        coupons.image = [UIImage imageNamed:@"conpousbanner2"];
        [popexitbg addSubview:coupons];
        [coupons mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaDee.mas_bottom).offset(10 * scroa);
            make.left.right.equalTo(popexitbg).inset(25);
            make.height.equalTo(coupons.mas_width).multipliedBy(88/275.);
        }];
        
        UILabel *citaAmm = [UILabel new];
        citaAmm.text = @"Get coupon";
        citaAmm.textAlignment = NSTextAlignmentLeft;
        citaAmm.numberOfLines = 0;
        citaAmm.font = [UIFont boldSystemFontOfSize:16 * scroa];
        [popexitbg addSubview:citaAmm];
        citaAmm.textColor = [UIColor colorWithRed:107.35/255.0 green:59.04/255.0 blue:0/255.0 alpha:1/1.0];
        [citaAmm mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(coupons.mas_bottom).offset(12 * scroa);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        
        UILabel *citaRat = [UILabel new];
        citaRat.text =  @"*This coupon will be automatically applied  when you apply for a loan";
        citaRat.numberOfLines = 0;
        citaRat.textAlignment = NSTextAlignmentLeft;
        citaRat.font = [UIFont systemFontOfSize:13];
        [popexitbg addSubview:citaRat];
        citaRat.textColor = [UIColor colorWithRed:152.48/255.0 green:152.48/255.0 blue:152.48/255.0 alpha:1/1.0];
        [citaRat mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaAmm.mas_bottom).offset(5 * scroa);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        
        UIButton *citapopacc = [UIButton new];
        citapopacc.titleLabel.font = [UIFont boldSystemFontOfSize:15];
        [citapopacc setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [citapopacc setTitle: @"Get it now！！" forState:UIControlStateNormal];
        [citapopacc setBackgroundImage:[UIImage imageNamed:@"citapopacc"] forState:UIControlStateNormal];
        [popexitbg addSubview:citapopacc];
        [citapopacc mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(popexitbg);
            make.bottom.mas_equalTo(-10 * scroa);
        }];
        
        [citapopacc addTarget:self action:@selector(citapopaccTap) forControlEvents:UIControlEventTouchUpInside];
        
        UIButton *citapopclse = [UIButton new];
        [citapopclse setBackgroundImage:[UIImage imageNamed:@"citapopclse"] forState:UIControlStateNormal];
        [popexitbg addSubview:citapopclse];
        [citapopclse mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-12);
            make.top.mas_equalTo(12);
        }];
        
        [citapopclse addTarget:self action:@selector(citapopclseTap) forControlEvents:UIControlEventTouchUpInside];
        
    }
    return self;
}

- (void)citapopclseTap {
    
    [self hide];
}

- (void)citapopaccTap {
  
    CitaCouponsApi *citaApi = [CitaCouponsApi new];
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        NSString *feed = [resData valueForKey:@"feed"];

        [[ToastView share] showWithMessage:feed];

        [self hideWithDidDisappearBlock:^(FWPopupBaseView *popupBaseView) {
           
        }];
        
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
    
}

- (void)configProperty
{
    FWPopupBaseViewProperty *property = [FWPopupBaseViewProperty manager];
    property.popupAlignment = FWPopupAlignmentCenter;
    property.popupAnimationStyle = FWPopupAnimationStyleScale;
    property.touchWildToHide = @"0";
    //    property.maskViewColor = [UIColor colorWithWhite:0 alpha:0.3];
    //    property.popupEdgeInsets = UIEdgeInsetsMake(0, 0, 0, 0);
    //    property.animationDuration = 0.2;
    self.vProperty = property;
}



@end
