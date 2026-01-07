//
//  CitaDanaIdViewController+Data.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import "CitaDanaIdViewController+Data.h"
#import <CitaDana-Swift.h>
#import "CitaDanaUploadApi.h"

@implementation CitaDanaIdViewController (Data)


- (void)citaDanaContentData {
    
    CitaDanaIdApi *citaApi = [CitaDanaIdApi new];
    citaApi.requestArgument = @{@"told": self.told};
    
    if (self.running.allKeys.count == 0) {
        
        LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
        [citaApi addAccessory:accessory];
        
    }
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {

            NSDictionary *storm = [resData valueForKey:@"storm"];
            
            self.running = [NSMutableDictionary dictionaryWithDictionary:[storm valueForKey:@"running"]];
            
            [self citaDanaContentUpdata];
            
            NSString *irish = [self.running valueForKey:@"irish"];
            
            NSString *everything = [self.running valueForKey:@"everything"];

            if (irish.length > 0 && everything.length == 0) {
                
                [self.gcview.gressView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.width.equalTo(self.gcview.cgress.mas_width).multipliedBy(0.5);
                    make.top.left.bottom.equalTo(self.gcview.cgress);
                }];
                
                self.gcview.cgresslbl.text = @"50%";
                
            } else if (everything.length > 0) {
                [self.gcview.gressView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.width.equalTo(self.gcview.cgress.mas_width).multipliedBy(1);
                    make.top.left.bottom.equalTo(self.gcview.cgress);
                }];
                
                self.gcview.cgresslbl.text = @"100%";
            } else {
                [self.gcview.gressView mas_remakeConstraints:^(MASConstraintMaker *make) {
                    make.width.equalTo(self.gcview.cgress.mas_width).multipliedBy(0);
                    make.top.left.bottom.equalTo(self.gcview.cgress);
                }];
                
                self.gcview.cgresslbl.text = @"0%";
            }
            
        }
        
            
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
}

- (void)citaDanaUpload:(UIImage *)image {
    
    CitaDanaUploadApi *citaApi = [CitaDanaUploadApi new];
    citaApi.upImage = image;
    citaApi.requestArgument = @{
        @"planting": (self.irish.length > 0) ? @"10" : @"11",
        @"stem": @"1"
    };
    
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithWindow:window];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        NSString *feed = [resData valueForKey:@"feed"];
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {
            
            NSDictionary *storm = [resData valueForKey:@"storm"];
            
            if (self.irish.length == 0) {
                
                NSString *melon = [storm valueForKey:@"melon"];
                
                NSArray *pink = [storm valueForKey:@"pink"];
            
                [self citaConfirmShow:melon pink:pink];
                
            } else {
                
                [CitaDanaDataUpload citaDanEventWithOneself:@"3" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];

            }
            
            
            
            [self citaDanaContentData];
            
        } else {
            
            [[ToastView share] showWithMessage:feed];

        }
         
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
    
}


@end
