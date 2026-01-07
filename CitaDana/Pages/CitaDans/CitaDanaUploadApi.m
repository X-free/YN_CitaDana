//
//  CitaDanaUploadApi.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import "CitaDanaUploadApi.h"

@implementation CitaDanaUploadApi


// 接口地址
- (NSString *)apiMethodName{
    return @"tsklqb/months";
}

// 请求方式
- (LCRequestMethod)requestMethod{
    return LCRequestMethodPost;
}


// 是否有上传数据
- (AFConstructingBlock)constructingBodyBlock {
    return ^(id<AFMultipartFormData> formData) {
        
        NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
        formatter.dateFormat = @"yyyyMMddHHmmss";
        
        NSData *data = [self compressQuality:self.upImage max:500];
        NSString *name = @"images";
        NSString *formKey = [formatter stringFromDate:NSDate.date];
        
        NSString *imageFileName = [NSString stringWithFormat:@"%@.png", formKey];

        NSString *type = @"image/*";
        
        [formData appendPartWithFileData:data name:name fileName:imageFileName mimeType:type];
    };
}

- (void)dealloc{
    NSLog(@"%s", __func__);
}

- (NSData *)compressQuality:(UIImage *)image max:(NSInteger)maxLength {
   CGFloat compression = 1;
    NSData *data = UIImageJPEGRepresentation(image, compression);
    if (data.length < maxLength) return data;
    CGFloat max = 1;
    CGFloat min = 0;
    for (int i = 0; i < 6; ++i) {
        compression = (max + min) / 2;
        data = UIImageJPEGRepresentation(image, compression);
        if (data.length < maxLength * 0.9) {
            min = compression;
        } else if (data.length > maxLength) {
            max = compression;
        } else {
            break;
        }
    }
    return data;
}


@end
