//
//  CitaCusEmergController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

#import "CitaCusEmergController.h"
#import <CitaDana-Swift.h>
#import <Masonry/Masonry.h>
#import "CDCusInputView.h"

@interface CitaCusEmergController ()


@property (nonatomic, strong) NSArray <NSMutableDictionary *> *size;

@property (nonatomic, assign) NSInteger gindex;

@property (weak, nonatomic) IBOutlet UIScrollView *citaScrollView;

@property (nonatomic, strong) UIStackView *stackView;



@property (nonatomic, strong) NSMutableArray <UITextField *> *citaInputs;


@end

@implementation CitaCusEmergController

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
    
//    self.enumPopup = [[CitaNumsPopupView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.92, [UIScreen mainScreen].bounds.size.width * 0.92 * 368/315.)];
//    
//    __weak typeof(self) weakSelf = self;
//    self.enumPopup.citaDanaNums = ^(NSDictionary * _Nonnull dic) {
//        
//        weakSelf.citaInputs[weakSelf.gindex].text = [dic valueForKey:@"oversight"];
//        
//        [weakSelf.size[weakSelf.gindex] setValue:[dic valueForKey:@"oversight"] forKey:@"gun"];
//        
//        NSString *planting = [NSString stringWithFormat:@"%@", [dic valueForKey:@"planting"]];
//        
//        [weakSelf.size[weakSelf.gindex] setValue:planting forKey:@"planting"];
//        
//    };
    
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
        [self.citaNextx setTitle:@"Berikutnya" forState:UIControlStateNormal];
    }

}

- (void)citaPopController {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}

- (void)citaDanaContentData {
    
    CitaEmergyApi *citaApi = [CitaEmergyApi new];
    citaApi.requestArgument = @{@"told": self.told};
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {

            NSDictionary *storm = [resData valueForKey:@"storm"];
            
           NSArray *size = [NSMutableArray arrayWithArray:[storm valueForKey:@"soils"]];
            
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
    
    
    NSMutableArray *arr = [NSMutableArray array];
    
    
    for (NSDictionary *dic in self.size) {
        
        NSMutableDictionary *citaDic = [NSMutableDictionary dictionary];

        NSString *speaking = [NSString stringWithFormat:@"%@", [dic valueForKey:@"speaking"]];
        NSString *oversight = [dic valueForKey:@"oversight"];
        NSString *ideas = [dic valueForKey:@"ideas"];

        [citaDic setValue:speaking forKey:@"speaking"];
        [citaDic setValue:oversight forKey:@"oversight"];
        [citaDic setValue:ideas forKey:@"ideas"];
        
        [arr addObject:citaDic];
        
        
    }
    
    CitaEmergyNextApi *citaApi = [CitaEmergyNextApi new];

    
    NSError *error;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:arr options:0 error:&error];

    if (!jsonData) {

    } else {
        
        NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];

        [citaD setValue:jsonString forKey:@"storm"];

    }

    citaApi.requestArgument = citaD;

    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        if (0 == family) {

            [CitaDanaDataUpload citaDanEventWithOneself:@"6" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];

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
        
        
        UIView *rview = [UIView new];
        rview.backgroundColor = [UIColor colorWithRed:255/255. green:250/255. blue:237/255. alpha:1];
        rview.layer.cornerRadius = 20;
        rview.layer.borderWidth = 1;
        rview.layer.borderColor = [UIColor colorWithRed:255/255. green:210/255. blue:87/255. alpha:1].CGColor;
        [self.stackView addArrangedSubview:rview];
        
        UIStackView *istack = [UIStackView new];
        istack.axis = UILayoutConstraintAxisVertical;
        istack.distribution = UIStackViewDistributionFill;
        [rview addSubview:istack];
        [istack mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(rview).insets(UIEdgeInsetsMake(12, 12, 12, 12));
        }];
        
        UILabel *citaLbel = [UILabel new];
        citaLbel.text = [dic valueForKey:@"dee"];
        citaLbel.font = [UIFont boldSystemFontOfSize:15];
        [istack addArrangedSubview:citaLbel];
        [istack setCustomSpacing:16 afterView:citaLbel];
        
        CitaCusEmergView *cusview = [CitaCusEmergView new];
        cusview.citaData = dic;
        [istack addArrangedSubview:cusview];
        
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


/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
