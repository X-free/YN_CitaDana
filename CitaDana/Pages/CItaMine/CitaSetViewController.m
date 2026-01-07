//
//  CitaSetViewController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/23.
//

#import "CitaSetViewController.h"
#import <CitaDana-Swift.h>
#import <Masonry/Masonry.h>
#import "CitaExitPopupView.h"
#import <FWPopupViewOC/FWPanPopupView.h>


@interface CitaSetViewController ()

@property (nonatomic, strong) CitaExitPopupView *exitPopup;

@end

@implementation CitaSetViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    
    NSString *dee = [sun isEqualToString:@"2"] ? @"Pengaturan" : @"Settings";

    UIButton *leftButton = [[UIButton alloc] init];
    
    [leftButton setImage:[UIImage imageNamed:@"citapopvc"] forState:UIControlStateNormal];
    
    [leftButton setTitle:[NSString stringWithFormat:@" %@", dee] forState:UIControlStateNormal];
        
    leftButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    
    [leftButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    
    [leftButton addTarget:self action:@selector(citaPopController) forControlEvents:UIControlEventTouchUpInside];

    UIBarButtonItem *leftItem = [[UIBarButtonItem alloc] initWithCustomView:leftButton];

    self.navigationItem.leftBarButtonItem = leftItem;
    
    
    UINib *cnib = [UINib nibWithNibName:@"CitaMineListCell" bundle:nil];

    CitaMineListCell *cell1 = [cnib instantiateWithOwner:nil options:nil].lastObject;
    cell1.citaView.layer.borderColor = [UIColor colorWithRed:255/255.0 green:124/255.0 blue:0 alpha:1].CGColor;
    cell1.citaIcon.contentMode = UIViewContentModeCenter;
    cell1.citaIcon.image = [UIImage imageNamed:@"citaexit"];
    cell1.citaLabel.text = [sun isEqualToString:@"2"] ? @"Pembatalan akun" : @"Account cancellation";
    [self.view addSubview:cell1];
    [cell1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.citaIcon.mas_bottom).offset(80);
        make.left.right.equalTo(self.view).inset(0);
        make.height.mas_equalTo(60);
    }];
    
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(extPopupClick)];
    [cell1 addGestureRecognizer:tap];

    UINib *cnib1 = [UINib nibWithNibName:@"CitaMineListCell" bundle:nil];

    CitaMineListCell *cell2 = [cnib1 instantiateWithOwner:nil options:nil].lastObject;
    cell2.citaView.layer.borderColor = [UIColor colorWithRed:255/255.0 green:124/255.0 blue:0 alpha:1].CGColor;
    cell2.citaIcon.image = [UIImage imageNamed:@"citadel"];
    cell2.citaIcon.contentMode = UIViewContentModeCenter;
    cell2.citaLabel.text = [sun isEqualToString:@"2"] ? @"Keluar" : @"Sign out";
    [self.view addSubview:cell2];
    [cell2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(cell1.mas_bottom).offset(20);
        make.left.right.equalTo(self.view).inset(0);
        make.height.mas_equalTo(60);
    }];
    
    UITapGestureRecognizer *dtap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(delPopupClick)];
    [cell2 addGestureRecognizer:dtap];
    
    self.exitPopup = [[CitaExitPopupView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.8, [UIScreen mainScreen].bounds.size.width * 0.8 * 253/315.)];

}

- (void)citaPopController {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}

- (void)extPopupClick {
 
    CitaDelViewController *citavc = [[CitaDelViewController alloc] initWithNibName:@"CitaDelViewController" bundle:[NSBundle mainBundle]];
    [self.navigationController pushViewController:citavc animated:YES];

}

- (void)delPopupClick {
    
    [self.exitPopup show];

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
