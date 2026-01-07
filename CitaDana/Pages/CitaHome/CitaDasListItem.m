//
//  CitaDasListItem.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import "CitaDasListItem.h"
#import <CitaDana-Swift.h>
#import <Masonry/Masonry.h>

@implementation CitaDasListItem

- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.gressView = [UIView new];
    self.gressView.backgroundColor = [UIColor colorWithRed:255/255.0 green:124/255.0 blue:0 alpha:1];
    [self.cgress addSubview:self.gressView];
        
    [self.gressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.equalTo(self.cgress);
        make.width.equalTo(self.cgress.mas_width).multipliedBy(0);
    }];
    
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
