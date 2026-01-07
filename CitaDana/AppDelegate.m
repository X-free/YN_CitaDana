//
//  AppDelegate.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/18.
//

#import "AppDelegate.h"
#import "LCNetworkConfig.h"
#import <CitaDana-Swift.h>
#import "LCProcessFilter.h"
#import <IQKeyboardManager/IQKeyboardManager.h>

@interface AppDelegate ()


@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    LCNetworkConfig *config = [LCNetworkConfig sharedInstance];
    config.mainBaseUrl = @"https://tcdq.dm-quick.com/jkusbyc";
   
    LCProcessFilter *filter = [[LCProcessFilter alloc] init];
    config.processRule = filter;

    
    [IQKeyboardManager sharedManager].enable = YES;
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;
    
    
    CitaGuideController *citaGuide = [CitaGuideController new];
    
    __weak typeof(self)weakself = self;
    citaGuide.citaEnterBloack = ^{
        weakself.window.rootViewController = CitaTabController.new;
        [weakself.window makeKeyAndVisible];
    };
    
    self.window.rootViewController = citaGuide;
    
    self.window.backgroundColor = UIColor.whiteColor;
    [self.window makeKeyWindow];
    
    return YES;
}



@end
