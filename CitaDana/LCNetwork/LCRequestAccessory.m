//
//  LCRequestAccessory.m
//  ShellMoney
//
//  Created by beike on 6/9/15.
//  Copyright (c) 2015 beik. All rights reserved.
//

#import "LCRequestAccessory.h"
#import <MBProgressHUD.h>

@interface LCRequestAccessory ()

@property (nonatomic, strong) MBProgressHUD *hud;

@end

@implementation LCRequestAccessory


- (instancetype) initWithWindow:(UIWindow *)window {
    
    if (self = [super init]) {
        
        _hud = [[MBProgressHUD alloc] initWithView:window];
        [window addSubview:_hud];
        _hud.mode = MBProgressHUDModeIndeterminate;

    }
    return self;

    
}

- (instancetype) initWithShowVC:(UIViewController *)vc{
    self = [super init];
    if (self) {
        
        _hud = [[MBProgressHUD alloc] initWithView:vc.view];

        
        [vc.view addSubview:_hud];
        _hud.mode = MBProgressHUDModeIndeterminate;
//        _hud.label.text = @"正在加载";
//        _hud.label.textColor = [UIColor whiteColor];
//        _hud.square = YES;
//        _hud.bezelView.style = MBProgressHUDBackgroundStyleSolidColor;
//        _hud.bezelView.backgroundColor = [UIColor blackColor];
//        _hud.backgroundView.backgroundColor = [UIColor clearColor];
//        _hud.backgroundColor = [UIColor clearColor];

    }
    return self;
}


- (void)requestWillStart:(id)request {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.hud show:YES];
    });
    
}

- (void)requestWillStop:(id)request {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.hud hide:NO];
    });
    
}

- (void)requestDidStop:(id)request{
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.hud hide:NO];
    });
}

@end
