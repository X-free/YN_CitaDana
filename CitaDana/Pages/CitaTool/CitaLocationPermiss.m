//
//  CitaLocationPermiss.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

#import "CitaLocationPermiss.h"
#import <CitaDana-Swift.h>

@implementation CitaLocationPermiss


+ (instancetype)sharedManager
{
    static CitaLocationPermiss* _sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        _sharedInstance = [[CitaLocationPermiss alloc] init];
        _sharedInstance.locationManager = [[CLLocationManager alloc] init];
        
        _sharedInstance.locationManager.desiredAccuracy = kCLLocationAccuracyBestForNavigation;
    });
    
    return _sharedInstance;
}

- (instancetype)init {
    if (self = [super init]) {
        _locationManager.delegate = self;
        
        self.commonPopup = [[CitaComPopupView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width * 0.8, [UIScreen mainScreen].bounds.size.width * 0.8 * 253/315.)];

    }
    return self;
}

- (CLAuthorizationStatus)authorizationStatus;
{
    CLAuthorizationStatus authorizationStatus = [[CitaLocationPermiss sharedManager].locationManager authorizationStatus];
    return authorizationStatus;
}

- (void)authorizeWithCompletion:(void(^)(BOOL granted,BOOL firstTime))completion;
{
    
    _locationManager.delegate = self;

    self.permissionCompletion = completion;
    
    CLAuthorizationStatus authorizationStatus = [self authorizationStatus];

    switch (authorizationStatus) {
        case kCLAuthorizationStatusAuthorizedAlways:
        case kCLAuthorizationStatusAuthorizedWhenInUse:
        {
            if (completion) {
                completion(YES,NO);
            }
            
            [self.locationManager startUpdatingLocation];
            
        } break;
        case kCLAuthorizationStatusNotDetermined:
        {
            
            dispatch_async(dispatch_get_main_queue(), ^{
                
                
                if (![CLLocationManager locationServicesEnabled]) {
                    if (completion) {
                        completion(NO,NO);
                    }
                    return;
                }
                
                [self.locationManager requestWhenInUseAuthorization];
                
            });

        }
            break;
        case kCLAuthorizationStatusDenied:
        case kCLAuthorizationStatusRestricted: {
            if (completion) {
                completion(NO,NO);
            }
        } break;
    }
}

- (void)stopGps
{
    if ( self.locationManager )
    {
        [_locationManager stopUpdatingLocation];
    }
}

-(void)locationManager:(CLLocationManager *)manager didChangeAuthorizationStatus:(CLAuthorizationStatus)status
{
    
    switch (status) {
       
        case kCLAuthorizationStatusAuthorizedWhenInUse:
        {
            [self.locationManager startUpdatingLocation];
        }
            break;
        
        default:
        {
            
        }
    }
    
    if (status != kCLAuthorizationStatusNotDetermined) {
        
        if (self.permissionCompletion) {
            self.permissionCompletion(status == kCLAuthorizationStatusAuthorizedWhenInUse, YES);
        }
    }
    
}

- (void)locationManagerDidChangeAuthorization:(CLLocationManager *)manager
{
    CLAuthorizationStatus authorizationStatus = [self authorizationStatus];

    if (authorizationStatus != kCLAuthorizationStatusNotDetermined) {
        
        if (self.permissionCompletion) {
            self.permissionCompletion(authorizationStatus == kCLAuthorizationStatusAuthorizedWhenInUse, YES);
        }
    }
    
}

- (void)locationManager:(CLLocationManager *)manager didUpdateLocations:(NSArray *)locations {
   
    
    if (locations.count) {
        CLLocation *location = [locations firstObject];
        
        self.inevitably = [NSString stringWithFormat:@"%.6f", location.coordinate.latitude];
        
        self.instructions = [NSString stringWithFormat:@"%.6f", location.coordinate.longitude];

        [self startReversingWithLocation:location];
    }
}

- (void)startReversingWithLocation:(CLLocation *)location {
     
    [self.geocoder reverseGeocodeLocation:location
                   completionHandler:^(NSArray *placemarks, NSError *error) {
        
        CLPlacemark *placemark = [placemarks lastObject];
        
        
        NSDictionary *parameters = @{@"missed":placemark.administrativeArea ?: @"",
                                     @"dilemma":placemark.ISOcountryCode ?: @"",
                                     @"sets":placemark.country ?: @"",
                                     @"preceeding":placemark.thoroughfare ?: @"",
                                     @"inevitably":self.inevitably,
                                     @"instructions":self.instructions,
                                     @"lettuce":placemark.locality ?: @"",
                                     @"beans":placemark.subLocality ?: @""
        };
        
        CitaLocationApi *citaApi = [CitaLocationApi new];
        
        citaApi.requestArgument = parameters;
        
//        LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
//        [citaApi addAccessory:accessory];
        
        [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
           
            
            
        } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
           
            
        }];
        
        
    }];
}
- (CLGeocoder *)geocoder {
    if (!_geocoder) {
        _geocoder = [[CLGeocoder alloc] init];
    }
    return _geocoder;
}

@end
