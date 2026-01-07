//
//  CDCusInputView.h
//  CitaDana
//
//  Created by Flyer Free on 2025/9/27.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^InptuClickBlock)(NSInteger);

typedef void(^InptuEndBlock)(NSInteger , NSString *);


@interface CDCusInputView : UIView<UITextFieldDelegate>

@property (nonatomic, assign) NSInteger index;

@property (weak, nonatomic) IBOutlet UIImageView *citaRow;

@property (weak, nonatomic) IBOutlet UITextField *citaInput;

@property (nonatomic, copy) InptuClickBlock block;

@property (nonatomic, copy) InptuEndBlock endBlock;

@property (nonatomic, strong) UIControl *citaControl;

@end

NS_ASSUME_NONNULL_END
