//
//  CitaLocationPermiss.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

#import <Foundation/Foundation.h>
#import <CoreLocation/CoreLocation.h>
#import "CitaComPopupView.h"

NS_ASSUME_NONNULL_BEGIN

@interface CitaLocationPermiss : NSObject<CLLocationManagerDelegate>

@property(nonatomic,strong) CLLocationManager *locationManager;

+ (instancetype)sharedManager;


@property (nonatomic, copy) NSString *inevitably;

@property (nonatomic, copy) NSString *instructions;

- (CLAuthorizationStatus)authorizationStatus;

- (void)authorizeWithCompletion:(void(^)(BOOL granted,BOOL firstTime))completion;

@property (nonatomic, copy) void (^permissionCompletion)(BOOL granted,BOOL firstTime);

@property (nonatomic, strong) CLGeocoder *geocoder;

@property (nonatomic, strong) CitaComPopupView *commonPopup;

@end

NS_ASSUME_NONNULL_END
