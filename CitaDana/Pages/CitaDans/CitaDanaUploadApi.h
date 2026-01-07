//
//  CitaDanaUploadApi.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/26.
//

#import "LCBaseRequest.h"

NS_ASSUME_NONNULL_BEGIN

@interface CitaDanaUploadApi : LCBaseRequest<LCAPIRequest>

@property (nonatomic, strong) UIImage *upImage;

@end

NS_ASSUME_NONNULL_END
