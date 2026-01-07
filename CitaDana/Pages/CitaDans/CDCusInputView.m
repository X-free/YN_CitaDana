//
//  CDCusInputView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

#import "CDCusInputView.h"
#import <Masonry/Masonry.h>

@implementation CDCusInputView

- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.citaInput.delegate = self;
    
    UIControl *control = [UIControl new];
    control.backgroundColor = UIColor.clearColor;
    [self addSubview:control];
    [control mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self);
    }];
    
    [control addTarget:self action:@selector(inptuClick) forControlEvents:UIControlEventTouchUpInside];
    
    self.citaControl = control;
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    
    if (self.endBlock) {
        self.endBlock(self.index, textField.text);
    }
    
}

- (void)inptuClick {
    
    if (self.block) {
        self.block(self.index);
    }
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
