//
//  CDCusProgressController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

#import "CDCusProgressController.h"
#import <CitaDana-Swift.h>
#import <Masonry/Masonry.h>
#import "CDCusInputView.h"

@interface CDCusProgressController ()

@property (nonatomic, strong) NSArray <NSMutableDictionary *> *size;

@property (nonatomic, assign) NSInteger gindex;

@property (weak, nonatomic) IBOutlet UIScrollView *citaScrollView;

@property (nonatomic, strong) UIStackView *stackView;

@property (nonatomic, strong) CitaNumsPopupView *enumPopup;

@property (nonatomic, strong) CitaWeiZhiPopupView *weizhiPopup;

@property (nonatomic, strong) NSMutableArray <UITextField *> *citaInputs;

@end

@implementation CDCusProgressController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.citaInputs = [NSMutableArray array];
    
    [self.citaScrollView addSubview:self.stackView];
    [self.stackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.citaScrollView);
        make.width.equalTo(self.citaScrollView);
    }];

    [self citaDanaContentData];
    
    self.enumPopup = [[CitaNumsPopupView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.92, [UIScreen mainScreen].bounds.size.width * 0.92 * 368/315.)];
    
    __weak typeof(self) weakSelf = self;
    self.enumPopup.citaDanaNums = ^(NSDictionary * _Nonnull dic) {
        
        weakSelf.citaInputs[weakSelf.gindex].text = [dic valueForKey:@"oversight"];
        
        [weakSelf.size[weakSelf.gindex] setValue:[dic valueForKey:@"oversight"] forKey:@"gun"];
        
        NSString *planting = [NSString stringWithFormat:@"%@", [dic valueForKey:@"planting"]];
        
        [weakSelf.size[weakSelf.gindex] setValue:planting forKey:@"planting"];
        
    };
    
    
    self.weizhiPopup = [[CitaWeiZhiPopupView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.92, [UIScreen mainScreen].bounds.size.width * 0.92 * 368/315.)];
    
    self.weizhiPopup.citaDanaWeizhi = ^(NSString * _Nonnull weizhi) {

        [weakSelf.size[weakSelf.gindex] setValue:weizhi forKey:@"gun"];
        weakSelf.citaInputs[weakSelf.gindex].text = weizhi;

    };
    
    NSString *dee = [self.citaDic valueForKey:@"dee"];

    UIButton *leftButton = [[UIButton alloc] init];
    
    [leftButton setImage:[UIImage imageNamed:@"citapopvc"] forState:UIControlStateNormal];
    
    [leftButton setTitle:[NSString stringWithFormat:@" %@", dee] forState:UIControlStateNormal];
        
    leftButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    
    [leftButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    
    [leftButton addTarget:self action:@selector(citaPopController) forControlEvents:UIControlEventTouchUpInside];

    UIBarButtonItem *leftItem = [[UIBarButtonItem alloc] initWithCustomView:leftButton];

    self.navigationItem.leftBarButtonItem = leftItem;
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];
    
    if ([sun isEqualToString:@"2"]) {
        [self.citaNext setTitle:@"Berikutnya" forState:UIControlStateNormal];
    }
    
}

- (void)citaPopController {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}

- (void)citaDanaContentData {
    
    LCProgressApi *citaApi = [LCProgressApi new];
    
    NSString *obviously = [self.citaDic valueForKey:@"obviously"];
    
    if ([obviously isEqualToString:@"any"]) {
        citaApi.apiurl = @"tsklqb/famine";

    } else if ([obviously isEqualToString:@"wants"]) {
        citaApi.apiurl = @"tsklqb/increasing";

    } else {
        citaApi.apiurl = @"tsklqb/soap";

    }
    
    citaApi.requestArgument = @{@"told": self.told};
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {

            NSDictionary *storm = [resData valueForKey:@"storm"];
            
           NSArray *size = [NSMutableArray arrayWithArray:[storm valueForKey:@"size"]];
            
            NSMutableArray *list = [NSMutableArray array];
            
            for (NSDictionary *dic in size) {
                
                NSMutableDictionary *data = [NSMutableDictionary dictionaryWithDictionary:dic];
                
                [list addObject:data];
            }
            
            self.size = list;
            
            [self citaDanaContentUpdata];
            
        }
        
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
}


- (IBAction)citaNextConfrim:(id)sender {
    
    NSMutableDictionary *citaD = [NSMutableDictionary dictionary];
    
    [citaD setValue:self.told forKey:@"told"];
    
    
    for (NSDictionary *dic in self.size) {
        
        NSString *decent = [dic valueForKey:@"decent"];
                
        
        NSString *family = [NSString stringWithFormat:@"%@", [dic valueForKey:@"family"]];

        
        if ([decent isEqualToString:@"him"]) {
            
            NSString *planting = [NSString stringWithFormat:@"%@", [dic valueForKey:@"planting"]];
            [citaD setValue:planting forKey:family];

            
        } else {
            
            NSString *gun = [NSString stringWithFormat:@"%@", [dic valueForKey:@"gun"]];

            [citaD setValue:gun forKey:family];

        }
        
    }
    
    
    LCProgressNextApi *citaApi = [LCProgressNextApi new];
    
    NSString *obviously = [self.citaDic valueForKey:@"obviously"];
    
    if ([obviously isEqualToString:@"any"]) {
        citaApi.apiurl = @"tsklqb/basket";

    } else if ([obviously isEqualToString:@"wants"]) {
        citaApi.apiurl = @"tsklqb/process";

    } else {
        citaApi.apiurl = @"tsklqb/meantime";

    }
    
    
    citaApi.requestArgument = citaD;
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        if (0 == family) {
            
            if ([obviously isEqualToString:@"any"]) {

                [CitaDanaDataUpload citaDanEventWithOneself:@"5" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];

            } else if ([obviously isEqualToString:@"wants"]) {

                [CitaDanaDataUpload citaDanEventWithOneself:@"7" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];

            } else {

                [CitaDanaDataUpload citaDanEventWithOneself:@"4" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];

            }
           
            [self.navigationController popViewControllerAnimated:YES];
            
        } else {
            
            [[ToastView share] showWithMessage:feed];

        }
        
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
}

- (void)citaDanaContentUpdata {
    
    NSInteger index = 0;
    
    for (NSDictionary *dic in self.size) {
        
        UILabel *citaLbel = [UILabel new];
        citaLbel.text = [dic valueForKey:@"dee"];
        citaLbel.font = [UIFont boldSystemFontOfSize:15];
        [self.stackView addArrangedSubview:citaLbel];
        
        UINib *cnib = [UINib nibWithNibName:@"CDCusInputView" bundle:nil];

        CDCusInputView *cusview = [cnib instantiateWithOwner:nil options:nil].lastObject;
        [self.stackView addArrangedSubview:cusview];
        
        [self.citaInputs addObject:cusview.citaInput];
        
        cusview.citaInput.placeholder = [dic valueForKey:@"dainty"];
        
        cusview.citaInput.text = [dic valueForKey:@"gun"];
        
        [cusview mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(42);
        }];
        
        NSInteger visitors = [[dic valueForKey:@"visitors"] intValue];
        
        if (visitors == 1) {
            cusview.citaInput.keyboardType = UIKeyboardTypeNumberPad;
        }
        
        NSString *decent = [dic valueForKey:@"decent"];
        
        cusview.index = index;
        
        if (![decent isEqualToString:@"doubt"]) {
            
            cusview.block = ^(NSInteger idx) {
                self.gindex = idx;
                
                if ([decent isEqualToString:@"long"]) {
                    self.weizhiPopup.citaVlau = @"";
                    self.weizhiPopup.citas = CitaAddrTool.shared.citalist;
                    
                    [self.weizhiPopup show];
                } else {
                    
                    NSArray *real = [dic valueForKey:@"real"];

                    [self.enumPopup.citaPicker selectRow:0 inComponent:0 animated:YES];

                    self.enumPopup.citas = real;
                    [self.enumPopup show];
                    
                    NSString *planting = [NSString stringWithFormat:@"%@", [dic valueForKey:@"planting"]];
                    
                    for (int i = 0; i < real.count; i ++) {
                        
                        NSDictionary *sreal = [real objectAtIndex:i];
                        
                        NSString *splanting = [NSString stringWithFormat:@"%@", [sreal valueForKey:@"planting"]];

                        
                        if ([planting isEqualToString:splanting]) {
                            
                            [self.enumPopup.citaPicker selectRow:i inComponent:0 animated:YES];
                            
                        }
                        
                    }
                    
                }
                
            };
            
            cusview.citaControl.hidden = NO;
            
            cusview.citaRow.hidden = NO;
            
        } else {

            cusview.citaControl.hidden = YES;
            
            cusview.citaRow.hidden = YES;
            
            cusview.endBlock = ^(NSInteger idx, NSString * _Nonnull value) {
                self.gindex = idx;

                [self.size[self.gindex] setValue:value forKey:@"gun"];
                self.citaInputs[self.gindex].text = value;

            };
            
        }
        
        index ++;
        
    }
    
}

- (UIStackView *)stackView {
    if (!_stackView) {
        _stackView = [UIStackView new];
        _stackView.distribution = UIStackViewDistributionFill;
        _stackView.axis = UILayoutConstraintAxisVertical;
        _stackView.alignment = UIStackViewAlignmentFill;
        _stackView.spacing = 15;
    }
    return _stackView;
}

@end
