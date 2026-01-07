//
//  CitaComPopupView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/30.
//

#import "CitaComPopupView.h"
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>

@implementation CitaComPopupView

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
        citaLbel.text = @"Permission Setting";
        citaLbel.font = [UIFont boldSystemFontOfSize:18];
        [popexitbg addSubview:citaLbel];
        citaLbel.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1];
        [citaLbel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(15);
            make.centerX.equalTo(popexitbg);
        }];
        
        UILabel *citaDee = [UILabel new];
        citaDee.numberOfLines = 0;
        citaDee.textAlignment = NSTextAlignmentCenter;
        citaDee.font = [UIFont systemFontOfSize:18];
        [popexitbg addSubview:citaDee];
        citaDee.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1];
        [citaDee mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaLbel.mas_bottom).offset(28);
            make.left.right.equalTo(popexitbg).inset(22);
        }];
        self.citaDee = citaDee;
        
        UIButton *citapopacc = [UIButton new];
        citapopacc.titleLabel.font = [UIFont boldSystemFontOfSize:15];
        [citapopacc setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [citapopacc setTitle: @"go setting" forState:UIControlStateNormal];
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
    
    [self hideWithDidDisappearBlock:^(FWPopupBaseView *popupBaseView) {
        
        NSURL *settingsURL = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
        if ([[UIApplication sharedApplication] canOpenURL:settingsURL]) {
            if (@available(iOS 10.0, *)) {
                [[UIApplication sharedApplication] openURL:settingsURL options:@{} completionHandler:nil];
            }
        }
        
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
