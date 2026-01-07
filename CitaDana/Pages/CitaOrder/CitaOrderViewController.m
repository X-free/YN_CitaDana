//
//  CitaOrderViewController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/20.
//

#import "CitaOrderViewController.h"
#import <GKPageScrollView/GKPageScrollView.h>
#import "CitaOrderListController.h"
#import "CitaOrderMenView.h"
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>


@interface CitaOrderViewController ()<GKPageScrollViewDelegate>

@property (nonatomic, strong) GKPageScrollView *pageScrollView;

@property (nonatomic, strong) CitaOrderMenView *menuView;

@end

@implementation CitaOrderViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

    if ([sun isEqualToString:@"1"]) {
        self.citaMemesan.text = @"Order";
    }
    
    self.view.backgroundColor = [UIColor colorWithRed:255/255.0 green:124.0/255.0 blue:0 alpha:1];
    
    UIView *cview = [UIView new];
    cview.backgroundColor = [UIColor whiteColor];
    cview.layer.cornerRadius = 20;
    [self.view addSubview:cview];
    [cview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake([CitaDanaTool citaWindow].safeAreaInsets.top + 52, 0, 0, 0));
    }];
    
    UINib *tnib = [UINib nibWithNibName:@"CitaOrderMenView" bundle:nil];
    CitaOrderMenView *mview = [tnib instantiateWithOwner:nil options:nil].lastObject;
    mview.frame = CGRectMake(0, 0, UIScreen.mainScreen.bounds.size.width - 30, 44);
    self.menuView = mview;
    mview.menuBlock = ^(NSInteger cidx) {
        
        [self.pageScrollView selectListWithIndex:(7 - cidx) animated:YES];

    };
    
    
    [cview addSubview:self.pageScrollView];
    [self.pageScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(cview).insets(UIEdgeInsetsMake(20, 15, [CitaDanaTool citaWindow].safeAreaInsets.bottom + 49, 15));
    }];
    [self.pageScrollView reloadData];
    
    
}

- (GKPageScrollView *)pageScrollView{
    if (!_pageScrollView) {
        _pageScrollView = [[GKPageScrollView alloc] initWithDelegate:self];
        _pageScrollView.ceilPointHeight = 0;
        _pageScrollView.allowListRefresh = YES;
        _pageScrollView.disableMainScrollInCeil = NO;
        _pageScrollView.backgroundColor = UIColor.clearColor;
        _pageScrollView.mainTableView.backgroundColor = UIColor.clearColor;
    }
    return _pageScrollView;
}

/// 返回是否懒加载列表（据此代理实现懒加载和非懒加载相应方法）
- (BOOL)shouldLazyLoadListInPageScrollView:(GKPageScrollView *)pageScrollView{
    return YES;
}

/// 返回tableHeaderView
- (UIView *)headerViewInPageScrollView:(GKPageScrollView *)pageScrollView{
    return nil;
}

/// 返回中间的segmentedView
- (UIView *)segmentedViewInPageScrollView:(GKPageScrollView *)pageScrollView {
   return self.menuView;
}

/// 返回列表的数量
- (NSInteger)numberOfListsInPageScrollView:(GKPageScrollView *)pageScrollView {
    return 3;
}

/// 返回视图
- (id<GKPageListViewDelegate>)pageScrollView:(GKPageScrollView *)pageScrollView initListAtIndex:(NSInteger)index {
    NSString * type = @"4";
    if (index == 0) {
        type = @"7";
    } else if (index == 1) {
        type = @"6";
    } else if (index == 2) {
        type = @"5";
    }
    
    CitaOrderListController *vc = [[CitaOrderListController alloc] initWithOrderType:type];
    [self addChildViewController:vc];
    return vc;
}

- (void)pageScrollView:(GKPageScrollView *)pageScrollView listDidAppearAtIndex:(NSInteger)index {
    
    UIButton *tBtn = [self.menuView.citaStack.arrangedSubviews objectAtIndex:index];
    
    self.menuView.citaMenB.backgroundColor = [UIColor clearColor];
    
    tBtn.backgroundColor = [UIColor colorWithRed:255/255.0 green:124.0/255.0 blue:0 alpha:1];
    
    [self.menuView.citaMenB setTitleColor:[UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1] forState:UIControlStateNormal];
    
    [tBtn setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    
    self.menuView.citaMenB = tBtn;
    
}

/// mainTableView滑动，用于实现导航栏渐变、头图缩放等功能
/// @param scrollView mainTableView
/// @param isMainCanScroll mainTableView是否可以滑动，YES表示可滑动，没有到达临界点，NO表示不可滑动，已到达临界点
- (void)mainTableViewDidScroll:(UIScrollView *)scrollView isMainCanScroll:(BOOL)isMainCanScroll{

}


// 更新cell属性，可自定义cell的背景色等
- (void)pageScrollView:(GKPageScrollView *)pageScrollView updateCell:(UITableViewCell *)cell {
    pageScrollView.pageView.backgroundColor = UIColor.clearColor;
    cell.backgroundColor = UIColor.clearColor;
}


/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
