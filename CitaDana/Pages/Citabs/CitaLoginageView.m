//
//  CitaLoginageView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/19.
//

#import "CitaLoginageView.h"
#import <CitaDana-Swift.h>
#import "CitaDanaTool.h"

@implementation CitaLoginageView

- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.several = [NSDate date].timeIntervalSince1970;
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];
    
    if ([sun isEqualToString:@"2"]) {
        
        self.numberTitle.text = @"Nomor telepon";
        self.numberField.placeholder = @"Masukkan nomor telepon Anda";
        
        self.vertifyTitle.text = @"Kode verifikasi";
        self.vertifyField.placeholder = @"Kode verifikasi";
        
        [self.citaCodeBtn setTitle:@"Dapatkan kode" forState:UIControlStateNormal];
        
        [self.citaLogin setTitle:@"Masuk" forState:UIControlStateNormal];

        [self.citaConsent setTitle:@"Saya setuju dengan" forState:UIControlStateNormal];
        
        [self.citaPrivacy setTitle:@"<Kebijakan privasi>" forState:UIControlStateNormal];

    }
    
    [self.numberField becomeFirstResponder];

}

- (IBAction)citaGetCodeReq:(id)sender {
    
    self.several = [NSDate date].timeIntervalSince1970;

    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    if (self.numberField.text.length == 0) {
        
        if ([sun isEqualToString:@"1"]) {
            [[ToastView share] showWithMessage:@"Enter your phone number"];

        } else {
            [[ToastView share] showWithMessage:@"Masukkan nomor telepon Anda"];

        }
        
        return;
    }
    
    CItaCodeApi *api = [CItaCodeApi new];
    api.requestArgument = @{@"famine": self.numberField.text};
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [api addAccessory:accessory];
    
    [api startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = api.responseJSONObject;
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {
            [self.vertifyField becomeFirstResponder];
            [self citaCountDown];
        }
        
        [[ToastView share] showWithMessage:feed];
            
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    

}

- (IBAction)citaDanInReq:(id)sender {
    

    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    if (self.numberField.text.length == 0) {
        
        if ([sun isEqualToString:@"1"]) {
            [[ToastView share] showWithMessage:@"Enter your phone number"];

        } else {
            [[ToastView share] showWithMessage:@"Masukkan nomor telepon Anda"];

        }
        
        return;
    }
    
    
    if (self.vertifyField.text.length == 0) {

        if ([sun isEqualToString:@"1"]) {
            [[ToastView share] showWithMessage:@"Enter your Verification"];

        } else {
            [[ToastView share] showWithMessage:@"Masukkan Verifikasi Anda"];

        }
        return;
    }
    
    if (self.citaConsent.selected == NO) {
        if ([sun isEqualToString:@"1"]) {
            [[ToastView share] showWithMessage:@"Please agree to the privacy policy first"];

        } else {
            [[ToastView share] showWithMessage:@"Harap setujui kebijakan privasi terlebih dahulu"];
        }
        return;
    }
    
    CitaDanInApi *api = [CitaDanInApi new];
    api.requestArgument = @{@"basket": self.numberField.text, @"patriotic": self.vertifyField.text};
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [api addAccessory:accessory];
    
    [api startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = api.responseJSONObject;
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        NSDictionary *storm = [resData valueForKey:@"storm"];
        
        
        
        if (0 != family) {
            [[ToastView share] showWithMessage:feed];
        } else {
            
            NSString *babel = [storm valueForKey:@"babel"];
            
            [[NSUserDefaults standardUserDefaults] setValue:babel forKey:@"babel"];
            [[NSUserDefaults standardUserDefaults] synchronize];
            
            [CitaDanaDataUpload citaDanEventWithOneself:@"1" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];
            
            [[CitaDanaTool currentTopViewController].navigationController popViewControllerAnimated:YES];
        }
        
            
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
}

- (IBAction)citaDanVozReq:(id)sender {
    self.several = [NSDate date].timeIntervalSince1970;

    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    if (self.numberField.text.length == 0) {
        
        if ([sun isEqualToString:@"1"]) {
            [[ToastView share] showWithMessage:@"Enter your phone number"];

        } else {
            [[ToastView share] showWithMessage:@"Masukkan nomor telepon Anda"];

        }
        
        return;
    }
    
    
    CitaVozApi *api = [CitaVozApi new];
    api.requestArgument = @{@"famine": self.numberField.text};
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [api addAccessory:accessory];
    
    [api startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = api.responseJSONObject;
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        if (0 == family) {
            [self.vertifyField becomeFirstResponder];
        }
        
        [[ToastView share] showWithMessage:feed];
            
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
    
}

- (IBAction)citaConsentClick:(id)sender {
    
    self.citaConsent.selected = !self.citaConsent.selected;
}

- (IBAction)citaPrivacyClick:(id)sender {
    
    NSString *toil = [[NSUserDefaults standardUserDefaults] stringForKey:@"toil"];
    
    if (!toil || toil.length == 0) {
        toil = @"https://dm-quick.com/TCDP.html";
    }
    
    CitaWebViewController *citaVc = [CitaWebViewController new];
    citaVc.citaUrl = toil;
    [[CitaDanaTool currentTopViewController].navigationController pushViewController:citaVc animated:YES];
    
}

- (void)citaCountDown {
    __block NSInteger timeout = 60; // 倒计时时间
    
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, queue);
    
    dispatch_source_set_timer(timer, dispatch_walltime(NULL, 0), 1.0 * NSEC_PER_SEC, 0);
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    
    dispatch_source_set_event_handler(timer, ^{
        if (timeout <= 0) { // 倒计时结束
            dispatch_source_cancel(timer);
            dispatch_async(dispatch_get_main_queue(), ^{
                
                NSString *code = [sun isEqualToString:@"2"] ? @"Dapatkan kode" : @"Get code";
                [self.citaCodeBtn setTitle:code forState:UIControlStateNormal];
                self.citaCodeBtn.userInteractionEnabled = YES;
            });
        } else {
            dispatch_async(dispatch_get_main_queue(), ^{
                [self.citaCodeBtn setTitle:[NSString stringWithFormat:@"%ldS", (long)timeout] forState:UIControlStateNormal];
                self.citaCodeBtn.userInteractionEnabled = NO;
            });
            timeout--;
        }
    });
    
    dispatch_resume(timer);
}

@end
