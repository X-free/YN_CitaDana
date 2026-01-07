//
//  CitaExitPopupView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/23.
//

#import "CitaExitPopupView.h"
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>

@implementation CitaExitPopupView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        [self configProperty];
        NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

        UIImageView *popexitbg = [UIImageView new];
        popexitbg.userInteractionEnabled = YES;
        popexitbg.image = [UIImage imageNamed:@"popexitbg"];
        [self addSubview:popexitbg];
        [popexitbg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self);
        }];
        
        UILabel *citaLbel = [UILabel new];
        citaLbel.text = [sun isEqualToString:@"2"] ? @"Keluar" : @"Sign out";
        citaLbel.font = [UIFont boldSystemFontOfSize:18];
        [popexitbg addSubview:citaLbel];
        citaLbel.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1];
        [citaLbel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(15);
            make.centerX.equalTo(popexitbg);
        }];
        
        UILabel *citaDee = [UILabel new];
        citaDee.text = [sun isEqualToString:@"2"] ? @"Apakah anda yakin ingin keluar dari aplikasi?" : @"Are you sure you want to exit the application?";
        citaDee.numberOfLines = 0;
        citaDee.textAlignment = NSTextAlignmentCenter;
        citaDee.font = [UIFont systemFontOfSize:18];
        [popexitbg addSubview:citaDee];
        citaDee.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1];
        [citaDee mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaLbel.mas_bottom).offset(15);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        
        
        UILabel *citaAmm = [UILabel new];
        citaAmm.text = @"8,000,000";
        citaAmm.textAlignment = NSTextAlignmentCenter;
        citaAmm.numberOfLines = 0;
        citaAmm.font = [UIFont boldSystemFontOfSize:25];
        [popexitbg addSubview:citaAmm];
        citaAmm.textColor = [UIColor colorWithRed:255/255.0 green:124/255.0 blue:0 alpha:1];
        [citaAmm mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaDee.mas_bottom).offset(15);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        
        
        UILabel *citaRat = [UILabel new];
        citaRat.text = [sun isEqualToString:@"2"] ? @"0.04%/hari" : @"0.04%/day";
        citaRat.numberOfLines = 0;
        citaRat.textAlignment = NSTextAlignmentCenter;
        citaRat.font = [UIFont systemFontOfSize:14];
        [popexitbg addSubview:citaRat];
        citaRat.textColor = [UIColor colorWithRed:85/255.0 green:85/255.0 blue:85/255.0 alpha:1];
        [citaRat mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaAmm.mas_bottom).offset(12);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        
        UIButton *citapopacc = [UIButton new];
        citapopacc.titleLabel.font = [UIFont boldSystemFontOfSize:15];
        [citapopacc setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [citapopacc setTitle:[sun isEqualToString:@"2"] ? @"Keluar" : @"Log out" forState:UIControlStateNormal];
        [citapopacc setBackgroundImage:[UIImage imageNamed:@"citapopacc"] forState:UIControlStateNormal];
        [popexitbg addSubview:citapopacc];
        [citapopacc mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(popexitbg);
            make.bottom.mas_equalTo(-16);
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
    
  
    CitaExitApi *citaApi = [CitaExitApi new];
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {

            [[NSUserDefaults standardUserDefaults] setValue:@"" forKey:@"babel"];
            [[NSUserDefaults standardUserDefaults] synchronize];
          
            [self hideWithDidDisappearBlock:^(FWPopupBaseView *popupBaseView) {
                
                [[CitaDanaTool currentTopViewController].navigationController popToRootViewControllerAnimated:NO];
                
                [CitaDanaTool currentTopViewController].tabBarController.selectedIndex = 0;
                    
                
            }];

            
        } else {
            
            NSString *feed = [resData valueForKey:@"feed"];

            [[ToastView share] showWithMessage:feed];

            
        }
        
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
