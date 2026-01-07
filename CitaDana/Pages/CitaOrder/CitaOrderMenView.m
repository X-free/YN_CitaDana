//
//  CitaOrderMenView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/22.
//

#import "CitaOrderMenView.h"

@implementation CitaOrderMenView

- (void)awakeFromNib {
    [super awakeFromNib];
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    if ([sun isEqualToString:@"2"]) {
    
        NSArray *citas = @[@"Menerapkan", @"Pembayaran", @"Dilunasi"];
        
        NSInteger idex = 0;
        
        for (UIView *view in self.citaStack.arrangedSubviews) {
            if ([view isKindOfClass:[UIButton class]]) {
                
                UIButton *btn = (UIButton *)view;
                
                if (idex < 3) {
                    [btn setTitle:citas[idex] forState:UIControlStateNormal];

                }
                
                idex ++;
            }
        }
        
    }
    
    self.citaMenB = self.citaProgress;
    
}

- (IBAction)citaMenuBarItemClick:(UIButton *)sender {
    
    
    self.citaMenB.backgroundColor = [UIColor clearColor];
    
    sender.backgroundColor = [UIColor colorWithRed:255/255.0 green:124.0/255.0 blue:0 alpha:1];
    
    [self.citaMenB setTitleColor:[UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1] forState:UIControlStateNormal];
    
    [sender setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    
    self.citaMenB = sender;
    
    if (self.menuBlock) {
        self.menuBlock(sender.tag);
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
