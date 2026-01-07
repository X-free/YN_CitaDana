//
//  CitaMainPageView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/19.
//

#import "CitaMainPageView.h"
#import <CitaDana-Swift.h>
#import <Masonry/Masonry.h>

@implementation CitaMainPageView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        UIImageView *citamainbg = [UIImageView new];
        citamainbg.image = [UIImage imageNamed:@"citamainbg"];
        citamainbg.contentMode = UIViewContentModeScaleAspectFill;
        [self addSubview:citamainbg];
        
        [citamainbg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.leading.trailing.equalTo(self);
            make.height.equalTo(citamainbg.mas_width).multipliedBy(298/375.);
        }];
        
        [self addSubview:self.citastack];
        [self.citastack mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citamainbg.mas_bottom).offset(0);
            make.left.right.equalTo(self);
            make.bottom.mas_equalTo(0);
        }];
        
        self.citaIcon = [UIImageView new];
        self.citaIcon.layer.cornerRadius = 6;
        self.citaIcon.clipsToBounds = YES;
        [citamainbg addSubview:self.citaIcon];
        [self.citaIcon mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(60);
            make.left.mas_equalTo(15);
            make.size.mas_equalTo(38);
        }];
        
        self.citaLabel = [UILabel new];
        self.citaLabel.textAlignment = NSTextAlignmentCenter;
        self.citaLabel.numberOfLines = 0;
        self.citaLabel.font = [UIFont boldSystemFontOfSize:16];
        [citamainbg addSubview:self.citaLabel];
        self.citaLabel.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255. alpha:1];
        [self.citaLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.citaIcon.mas_right).offset(7);
            make.centerY.equalTo(self.citaIcon);
        }];
        
        self.citaTlbl = [UILabel new];
        self.citaTlbl.textAlignment = NSTextAlignmentCenter;
        self.citaTlbl.numberOfLines = 0;
        self.citaTlbl.font = [UIFont systemFontOfSize:12];
        [citamainbg addSubview:self.citaTlbl];
        self.citaTlbl.textColor = [UIColor whiteColor];
        [self.citaTlbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(citamainbg.mas_centerX).offset(-47 * UIScreen.mainScreen.bounds.size.width/375.);
            make.top.equalTo(citamainbg.mas_centerY).offset(-6 * UIScreen.mainScreen.bounds.size.width/375.);
        }];
        
        self.citaTVlbl = [UILabel new];
        self.citaTVlbl.textAlignment = NSTextAlignmentCenter;
        self.citaTVlbl.numberOfLines = 0;
        self.citaTVlbl.font = [UIFont boldSystemFontOfSize:13];
        [citamainbg addSubview:self.citaTVlbl];
        self.citaTVlbl.textColor = [UIColor whiteColor];
        [self.citaTVlbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.citaTlbl.mas_bottom).offset(5);
            make.right.equalTo(self.citaTlbl);
        }];
        
        self.citaRlbl = [UILabel new];
        self.citaRlbl.textAlignment = NSTextAlignmentCenter;
        self.citaRlbl.numberOfLines = 0;
        self.citaRlbl.font = [UIFont systemFontOfSize:12];
        [citamainbg addSubview:self.citaRlbl];
        self.citaRlbl.textColor = [UIColor whiteColor];
        [self.citaRlbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(citamainbg.mas_centerX).offset(-47 * UIScreen.mainScreen.bounds.size.width/375.);
            make.top.equalTo(citamainbg.mas_centerY).offset(65 * UIScreen.mainScreen.bounds.size.width/375.);
        }];
        
        self.citaRVlbl = [UILabel new];
        self.citaRVlbl.textAlignment = NSTextAlignmentCenter;
        self.citaRVlbl.numberOfLines = 0;
        self.citaRVlbl.font = [UIFont boldSystemFontOfSize:13];
        [citamainbg addSubview:self.citaRVlbl];
        self.citaRVlbl.textColor = [UIColor whiteColor];
        [self.citaRVlbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.citaRlbl.mas_bottom).offset(5);
            make.right.equalTo(self.citaRlbl);
        }];
        
        
        
        self.citaAlbl = [UILabel new];
        self.citaAlbl.textAlignment = NSTextAlignmentCenter;
        self.citaAlbl.numberOfLines = 0;
        self.citaAlbl.font = [UIFont systemFontOfSize:16];
        [citamainbg addSubview:self.citaAlbl];
        self.citaAlbl.textColor = [UIColor whiteColor];
        [self.citaAlbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.equalTo(citamainbg.mas_right).offset(-15 * UIScreen.mainScreen.bounds.size.width/375.);
            make.top.equalTo(citamainbg.mas_centerY).offset(15 * UIScreen.mainScreen.bounds.size.width/375.);
        }];
        
        self.citaAVlbl = [UILabel new];
        self.citaAVlbl.textAlignment = NSTextAlignmentCenter;
        self.citaAVlbl.numberOfLines = 0;
        self.citaAVlbl.font = [UIFont boldSystemFontOfSize:32];
        [citamainbg addSubview:self.citaAVlbl];
        self.citaAVlbl.textColor = [UIColor whiteColor];
        [self.citaAVlbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.citaAlbl.mas_bottom).offset(12);
            make.right.equalTo(self.citaAlbl);
        }];
        
        
        UIButton *citapopacc = [UIButton new];
        citapopacc.userInteractionEnabled = NO;
        citapopacc.titleLabel.font = [UIFont boldSystemFontOfSize:15];
        [citapopacc setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [citapopacc setTitle:@"" forState:UIControlStateNormal];
        [citapopacc setBackgroundImage:[UIImage imageNamed:@"citamacc"] forState:UIControlStateNormal];
        [self.citastack addArrangedSubview:citapopacc];
        self.citapopacc = citapopacc;
//        
//        UILabel *type = [UILabel new];
//        type.text = @"150day";
//        type.textAlignment = NSTextAlignmentCenter;
//        type.font = [UIFont boldSystemFontOfSize:35];
//        
    
        
    }
    return self;
}

- (UIStackView *)citastack {
    if (!_citastack) {
        _citastack = [UIStackView new];
        _citastack.distribution = UIStackViewDistributionFill;
        _citastack.axis = UILayoutConstraintAxisVertical;
        _citastack.alignment = UIStackViewAlignmentCenter;
    }
    return _citastack;
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
