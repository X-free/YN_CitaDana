//
//  CDBaseViewController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/18.
//

#import "CDBaseViewController.h"
#import <CitaDana-Swift.h>

@interface CDBaseViewController ()

@end

@implementation CDBaseViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.several = [NSDate date].timeIntervalSince1970;

    [[CitaAddrTool shared] citaGList];
    
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
