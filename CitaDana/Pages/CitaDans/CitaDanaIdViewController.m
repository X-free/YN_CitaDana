//
//  CitaDanaIdViewController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import "CitaDanaIdViewController.h"
#import "CitaDasListItem.h"
#import <Masonry/Masonry.h>
#import <AVFoundation/AVCaptureDevice.h>
#import "CitaDanaIdViewController+Data.h"
#import <CitaDana-Swift.h>
#import <SDWebImage/SDWebImage.h>

@interface CitaDanaIdViewController ()<UIImagePickerControllerDelegate, UINavigationControllerDelegate>


@property (weak, nonatomic) IBOutlet UIView *citaContent;

@property (nonatomic, strong) UIStackView *stackView;

@property (nonatomic, strong) CItaDanaIdView *citaFront;

@property (nonatomic, strong) CItaDanaIdView *citaBack;

@property (nonatomic, strong) CitaDanaIdGuideView *guidePopup;

@property (nonatomic, strong) CitaDanaIdConfriView *confriPopup;
@property (nonatomic, strong) UIImagePickerController *imgPicker;

@end

@implementation CitaDanaIdViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    self.planting = @"11";

    NSString *dee = [self.citaDic valueForKey:@"dee"];
   
    UIButton *leftButton = [[UIButton alloc] init];
    
    [leftButton setImage:[UIImage imageNamed:@"citapopvc"] forState:UIControlStateNormal];
    
    [leftButton setTitle:[NSString stringWithFormat:@" %@", dee] forState:UIControlStateNormal];
        
    leftButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    
    [leftButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    
    [leftButton addTarget:self action:@selector(citaPopController) forControlEvents:UIControlEventTouchUpInside];

    UIBarButtonItem *leftItem = [[UIBarButtonItem alloc] initWithCustomView:leftButton];

    self.navigationItem.leftBarButtonItem = leftItem;
    
    [self.citaScrollView addSubview:self.stackView];
    [self.stackView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.citaScrollView);
        make.width.equalTo(self.citaScrollView);
    }];
    
    
    UINib *cnib = [UINib nibWithNibName:@"CitaDasListItem" bundle:nil];

    CitaDasListItem *cview = [cnib instantiateWithOwner:nil options:nil].lastObject;
    [cview.cicon sd_setImageWithURL:[NSURL URLWithString:[self.citaDic valueForKey:@"cases"]]];
    cview.clbel.text = [self.citaDic valueForKey:@"dee"];
    [self.stackView addArrangedSubview:cview];
    [cview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.equalTo(cview.mas_width).multipliedBy(76/351.0);
    }];
   
    self.gcview = cview;
    [cview.gressView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.width.equalTo(cview.cgress.mas_width).multipliedBy(0);
        make.top.left.bottom.equalTo(cview.cgress);
    }];
    
    cview.cgresslbl.text = @"0%";
    
    
    [self.stackView addArrangedSubview:self.citaFront];
    
    [self.stackView addArrangedSubview:self.citaBack];
    
    
    self.guidePopup = [[CitaDanaIdGuideView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.92, [UIScreen mainScreen].bounds.size.width * 0.92 * 403/315.)];

    self.confriPopup = [[CitaDanaIdConfriView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.92, [UIScreen mainScreen].bounds.size.width * 0.92 * 368/315.)];
    
    __weak typeof(self)weakSelf = self;
    [self.confriPopup setCitaDanaConfirm:^{
        
        [CitaDanaDataUpload citaDanEventWithOneself:@"2" several:[NSString stringWithFormat:@"%f", weakSelf.several] rock:@""];

        [weakSelf citaDanaContentData];
    }];
    
    self.guidePopup.citaDanaGuide = ^{
        [weakSelf starCamera];
    };
    
    [self citaDanaContentData];
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];
    
    if ([sun isEqualToString:@"2"]) {
        self.citaInfo.image = [UIImage imageNamed:@"citainfo2"];
        [self.citaNext setTitle:@"Berikutnya" forState:UIControlStateNormal];
    }
    
}

- (void)citaPopController {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}

- (void)citaDanaContentUpdata {
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    self.irish = [self.running valueForKey:@"irish"];

    self.citaFront.citaLabel.text = [self.running valueForKey:@"shillelagh"];
    
    if ([sun isEqualToString:@"2"]) {
        [self.citaFront.citaIcon sd_setImageWithURL:[NSURL URLWithString:[self.running valueForKey:@"irish"]] placeholderImage:[UIImage imageNamed:@"citafront2"]];

    } else {
        [self.citaFront.citaIcon sd_setImageWithURL:[NSURL URLWithString:[self.running valueForKey:@"irish"]] placeholderImage:[UIImage imageNamed:@"citafront"]];

    }
    
    self.citaBack.citaLabel.text = [self.running valueForKey:@"root"];
    [self.citaBack.citaIcon sd_setImageWithURL:[NSURL URLWithString:[self.running valueForKey:@"everything"]] placeholderImage:[UIImage imageNamed:@"citaback"]];
    
}

- (IBAction)citaNextDanaTap:(id)sender {
    
    NSString *everything = [self.running valueForKey:@"everything"];
    
    
    if (self.irish.length > 0 && everything.length > 0) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    
    [self citaDanaNextFill];
    
}

- (void)citaDanaNextFill {
    
    self.several = [NSDate date].timeIntervalSince1970;

    NSString *everything = [self.running valueForKey:@"everything"];

    if (self.irish.length > 0 && everything.length > 0) {
        
        return;
    }

    if (self.irish.length > 0) {
        
        NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];
        
        if ([sun isEqualToString:@"2"]) {
            self.guidePopup.citafrontsample.image = [UIImage imageNamed:@"citabacksample2"];

        } else {
            self.guidePopup.citafrontsample.image = [UIImage imageNamed:@"citabacksample"];
        }
        
        self.guidePopup.citaIcon.contentMode = UIViewContentModeScaleAspectFit;
        
        self.guidePopup.citaIcon.image = [UIImage imageNamed:@"citaback"];

    }
    
    [self.guidePopup show];

}

- (void)citaConfirmShow:(NSString *)melon pink:(NSArray <NSDictionary *> *)pink {
    
    self.confriPopup.melon = melon;
    
    NSMutableArray *arr = [NSMutableArray array];
    
    for (NSDictionary *dic in pink) {
        NSMutableDictionary *ndic = [NSMutableDictionary dictionaryWithDictionary:dic];
        
        [arr addObject:ndic];
    }
    
    self.confriPopup.told = self.told;

    self.confriPopup.pink = arr;

    [self.confriPopup show];
    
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


- (CItaDanaIdView *)citaFront {
    
    if (!_citaFront) {
        UINib *cnib = [UINib nibWithNibName:@"CItaDanaIdView" bundle:nil];

        _citaFront = [cnib instantiateWithOwner:nil options:nil].lastObject;
        
        NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

        if ([sun isEqualToString:@"2"]) {
            _citaFront.citaIcon.image = [UIImage imageNamed:@"citafront2"];

        } else {
            _citaFront.citaIcon.image = [UIImage imageNamed:@"citafront"];
        }
        
        _citaFront.citaIcon.contentMode = UIViewContentModeScaleAspectFill;
        
        _citaFront.citaLabel.text = @"Front of ID photo";
        
        [_citaFront addTarget:self action:@selector(citaDanaNextFill) forControlEvents:UIControlEventTouchUpInside];
    }
    return _citaFront;
}

- (CItaDanaIdView *)citaBack {
    
    if (!_citaBack) {
        UINib *cnib = [UINib nibWithNibName:@"CItaDanaIdView" bundle:nil];

        _citaBack = [cnib instantiateWithOwner:nil options:nil].lastObject;
        
        _citaBack.citaIcon.image = [UIImage imageNamed:@"citaback"];
        
        _citaBack.citaIcon.contentMode = UIViewContentModeScaleAspectFill;
        
        _citaBack.citaLabel.text = @"Face recognition";
        
        [_citaBack addTarget:self action:@selector(citaDanaNextFill) forControlEvents:UIControlEventTouchUpInside];

    }
    return _citaBack;
}

- (void)starCamera {
    __weak typeof(self) weakSelf = self;
    [AVCaptureDevice requestAccessForMediaType:(AVMediaTypeVideo) completionHandler:^(BOOL granted) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (granted) {
                if ([UIImagePickerController isSourceTypeAvailable:(UIImagePickerControllerSourceTypeCamera)]) {
                    [self openCamera];
                } else {
                    
                    [CitaLocationPermiss sharedManager].commonPopup.citaDee.text = @"Camera access is denied. To restore these features, please open Settings > Privacy > Camera, find our app, and enable access.";
                    [[CitaLocationPermiss sharedManager].commonPopup show];
                    
                }
            } else {
                [CitaLocationPermiss sharedManager].commonPopup.citaDee.text = @"Camera access is denied. To restore these features, please open Settings > Privacy > Camera, find our app, and enable access.";
                [[CitaLocationPermiss sharedManager].commonPopup show];
            }
        });
    }];
}
- (void)openCamera {
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.imgPicker setSourceType:UIImagePickerControllerSourceTypeCamera];
        
        if (self.irish.length == 0) {
            self.imgPicker.cameraDevice = UIImagePickerControllerCameraDeviceRear;
        } else {
            self.imgPicker.cameraDevice = UIImagePickerControllerCameraDeviceFront;
        }
        [self presentViewController:self.imgPicker animated:YES completion:nil];
    });
}

#pragma mark - <UIImagePickerControllerDelegate>
- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    UIImage *image = info[UIImagePickerControllerOriginalImage];
   
    [self.imgPicker dismissViewControllerAnimated:NO completion:^{
        if (image) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self citaDanaUpload:image];
            });
            
        }
    }];
    
}

- (UIImagePickerController *)imgPicker {
    if (!_imgPicker) {
        _imgPicker = [UIImagePickerController new];
        _imgPicker.delegate = self;
    }
    return _imgPicker;
}


@end
