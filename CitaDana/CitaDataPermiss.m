//
//  CitaDataPermiss.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

#import "CitaDataPermiss.h"
#import "CitaLocationPermiss.h"
#import <AppTrackingTransparency/AppTrackingTransparency.h>
#import <UIKit/UIKit.h>
#import <AdSupport/AdSupport.h>
#import <CitaDana-Swift.h>
#include <mach/mach.h>
#include <sys/param.h>
#include <sys/mount.h>

@implementation CitaDataPermiss


+ (void)datatPermissRequest {
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        
        [[CitaLocationPermiss sharedManager] authorizeWithCompletion:^(BOOL granted, BOOL firstTime) {
                
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                [self trackingRequest];
            });
            
            
        }];
        
    });
    
}

+ (void)trackingRequest {
    
    [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {
        
        [self uploadTracking];
        
    }];
}

+ (void)uploadTracking {
    
    NSMutableDictionary *citaDic = [NSMutableDictionary dictionary];
    
    [citaDic setValue:[self citacars] forKey:@"humble"];
    
    [citaDic setValue:[self citafarmer] forKey:@"peas"];
    
    CItaGoogleApi *citaApi = [CItaGoogleApi new];
    
    citaApi.requestArgument = citaDic;
    
//    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
//    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
       
        
        
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
       
        
    }];
    
    
}

+ (NSString *)citacars {
    
    NSString *gabardineIdfa = @"";
  
    ASIdentifierManager *manager = [ASIdentifierManager sharedManager];

    gabardineIdfa = [[manager advertisingIdentifier] UUIDString];

    return gabardineIdfa;
}

+ (NSString *)citafarmer {
    NSString *key = @"keychian.cita.uuid";
    NSString *macadamDevice = [self loadDataForKey:key];
    
    if (!macadamDevice) {
        macadamDevice = [[[UIDevice currentDevice] identifierForVendor] UUIDString];
        [self cita_saveData:macadamDevice forKey:key];
    }
    return macadamDevice;
}

+ (void)cita_saveData:(id)data forKey:(NSString *)key {
    NSMutableDictionary *numericalQuery = [self getKeychainQuery:key];
    SecItemDelete((CFDictionaryRef)numericalQuery);
    [numericalQuery setObject:[NSKeyedArchiver archivedDataWithRootObject:data] forKey:(id)kSecValueData];
    SecItemAdd((CFDictionaryRef)numericalQuery, NULL);
}

+ (id)loadDataForKey:(NSString *)key {
    id ret = nil;
    NSMutableDictionary *numericalQuery = [self getKeychainQuery:key];
    [numericalQuery setObject:(id)kCFBooleanTrue forKey:(id)kSecReturnData];
    [numericalQuery setObject:(id)kSecMatchLimitOne forKey:(id)kSecMatchLimit];
    
    CFDataRef eventData = NULL;
    if (SecItemCopyMatching((CFDictionaryRef)numericalQuery, (CFTypeRef *)&eventData) == noErr) {
        @try {
            ret = [NSKeyedUnarchiver unarchiveObjectWithData:(__bridge NSData *)eventData];
        } @catch (NSException *e) {
            NSLog(@"Unarchive failed: %@", e);
        } @finally {}
    }
    if (eventData) CFRelease(eventData);
    return ret;
}


+ (NSMutableDictionary *)getKeychainQuery:(NSString *)key {
    return [NSMutableDictionary dictionaryWithObjectsAndKeys:
            (id)kSecClassGenericPassword, (id)kSecClass,
            key, (id)kSecAttrAccount,
            (id)kSecAttrAccessibleAfterFirstUnlock, (id)kSecAttrAccessible,
            nil];
}

+ (NSMutableDictionary *)citashoots {
    NSMutableDictionary *shoots = [NSMutableDictionary dictionary];
    
    [shoots setValue:[self getTotalDiskSize] forKey:@"pulverize"];
    [shoots setValue:[self getNewFreeSize] forKey:@"thoroughly"];
    
    [shoots setValue:[self getTotalMemorySize] forKey:@"inactive"];
    [shoots setValue:[self getAvailableMemorySize] forKey:@"deeply"];
    
    return shoots;
}

#pragma 获取总内存大小
+ (NSString *)getTotalMemorySize{
    long long totalMemorySize = [NSProcessInfo processInfo].physicalMemory;
    return [self fileSizeToString:totalMemorySize];
}

#pragma 获取当前可用内存
+ (NSString *)getAvailableMemorySize {
    vm_statistics_data_t vmStats;
    mach_msg_type_number_t infoCount = HOST_VM_INFO_COUNT;
    kern_return_t kernReturn = host_statistics(mach_host_self(), HOST_VM_INFO, (host_info_t)&vmStats, &infoCount);
    if (kernReturn != KERN_SUCCESS) {
        return @"内存查找失败";
    }
    long long availableMemorySize = ((vm_page_size * vmStats.free_count + vm_page_size * vmStats.inactive_count));
    return [self fileSizeToString:availableMemorySize];
}

#pragma 获取总磁盘容量
+ (NSString *)getTotalDiskSize {
    struct statfs buf;
    unsigned long long totalDiskSize = -1;
    if (statfs("/var", &buf) >= 0) {
        totalDiskSize = (unsigned long long)(buf.f_bsize * buf.f_blocks);
    }
    return [self fileSizeToString:totalDiskSize];
}

+ (NSString *)fileSizeToString:(unsigned long long)fileSize {
    NSInteger KB = 1024;
    NSInteger MB = KB*KB;
    NSInteger GB = MB*KB;
    return [NSString stringWithFormat:@"%llu",(fileSize)];
}

#pragma mark - 获取可用磁盘容量
+ (NSString *)getNewFreeSize {

    NSError *error = nil;
        NSDictionary *results = [[[NSURL alloc] initFileURLWithPath:NSTemporaryDirectory()] resourceValuesForKeys:@[NSURLVolumeAvailableCapacityForImportantUsageKey] error:&error];
        if(error){return @"-1";}
    
        return [NSString stringWithFormat:@"%@",results[NSURLVolumeAvailableCapacityForImportantUsageKey]];
}

@end
