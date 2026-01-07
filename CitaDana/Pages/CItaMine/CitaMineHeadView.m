//
//  CitaMineHeadView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/23.
//

#import "CitaMineHeadView.h"

@implementation CitaMineHeadView

- (void)awakeFromNib {
    [super awakeFromNib];
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    if ([sun isEqualToString:@"2"]) {
        self.citaWelcom.text = @"Selamat Datang di Tunai Cita";
        self.citaBanner.image = [UIImage imageNamed:@"banner2"];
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
