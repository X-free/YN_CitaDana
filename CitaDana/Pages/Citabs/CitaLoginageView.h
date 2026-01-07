//
//  CitaLoginageView.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/19.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface CitaLoginageView : UIView
@property (weak, nonatomic) IBOutlet UILabel *numberTitle;

@property (weak, nonatomic) IBOutlet UITextField *numberField;

@property (weak, nonatomic) IBOutlet UILabel *vertifyTitle;

@property (weak, nonatomic) IBOutlet UITextField *vertifyField;
@property (weak, nonatomic) IBOutlet UIButton *citaCodeBtn;

@property (assign, nonatomic) NSTimeInterval several;

@property (weak, nonatomic) IBOutlet UIButton *citaLogin;


@property (weak, nonatomic) IBOutlet UIButton *citaConsent;

@property (weak, nonatomic) IBOutlet UIButton *citaPrivacy;


@end

NS_ASSUME_NONNULL_END
