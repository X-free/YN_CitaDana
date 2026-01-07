//
//  CitaOrderListController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/20.
//

#import "CitaOrderListController.h"
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>
#import <SDWebImage/SDWebImage.h>
#import <SVPullToRefresh/SVPullToRefresh.h>

@interface CitaOrderListController ()<UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, copy) void(^listScrollViewDidScroll)(UIScrollView *scrollView);

@property (nonatomic, copy) NSString *admitting;

@property (nonatomic, strong) UITableView *ctableView;

@property (nonatomic, strong) NSArray <NSMutableDictionary *> *size;

@property (nonatomic, strong) CityEmptyView *emptyView;

@end

@implementation CitaOrderListController

- (instancetype)initWithOrderType:(NSString *)type {
    self = [super init];
    if (self) {
        self.admitting = type;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self.view addSubview:self.ctableView];
    [self.ctableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    self.ctableView.backgroundColor = [UIColor clearColor];
    
    [self.ctableView registerNib:[UINib nibWithNibName:@"CitaRecodrCellItem" bundle:[NSBundle mainBundle]] forCellReuseIdentifier:@"CitaRecodrCellItem"];
    
    UINib *cnib = [UINib nibWithNibName:@"CityEmptyView" bundle:nil];

    self.emptyView = [cnib instantiateWithOwner:nil options:nil].lastObject;

    [self.ctableView addSubview:self.emptyView];
    [self.emptyView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.ctableView);
    }];
    
    
    [self.ctableView addPullToRefreshWithActionHandler:^{
        [self citaDanaContentData];

    }];
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    
    [self citaDanaContentData];
}

- (void)citaDanaContentData {
    
    CitaOrdRecodApi *citaApi = [CitaOrdRecodApi new];
    citaApi.requestArgument = @{@"admitting": self.admitting};
    
    LCRequestAccessory *accessory = [[LCRequestAccessory alloc] initWithShowVC:[CitaDanaTool currentTopViewController]];
    [citaApi addAccessory:accessory];
    
    [citaApi startWithBlockSuccess:^(__kindof LCBaseRequest * _Nonnull request) {
        
        [self.ctableView.pullToRefreshView stopAnimating];
        
        NSDictionary *resData = citaApi.responseJSONObject;
        
        
        NSInteger family = [[resData valueForKey:@"family"] intValue];
        
        if (0 == family) {

            NSDictionary *storm = [resData valueForKey:@"storm"];
            
           NSArray *size = [NSMutableArray arrayWithArray:[storm valueForKey:@"hoeing"]];
            
            NSMutableArray *list = [NSMutableArray array];
            
            for (NSDictionary *dic in size) {
                
                NSMutableDictionary *data = [NSMutableDictionary dictionaryWithDictionary:dic];
                
                [list addObject:data];
            }
            
            self.size = list;
            
            self.emptyView.hidden = list.count > 0;
            
            [self.ctableView reloadData];
            
        }
        
    } failure:^(__kindof LCBaseRequest * _Nonnull request, NSError * _Nullable error) {
        [self.ctableView.pullToRefreshView stopAnimating];
        
    }];
    
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.size.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return 1;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 10.f;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 0.00001f;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    return UIView.new;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return UIView.new;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    CitaRecodrCellItem *item = [tableView dequeueReusableCellWithIdentifier:@"CitaRecodrCellItem"];
    item.selectionStyle = UITableViewCellSelectionStyleNone;
        
    item.contentView.layer.borderColor = [UIColor colorWithRed:255/255.0 green:124.0/255.0 blue:0 alpha:1].CGColor;
    
    NSDictionary *data = [self.size objectAtIndex:indexPath.section];
    
    [item.citaIcon sd_setImageWithURL:[NSURL URLWithString:[data valueForKey:@"co"]]];
    
    item.citaLabel.text = [data valueForKey:@"operation"];
    
    item.citaAmout.text = [data valueForKey:@"stress"];
    
    [item.citaCheck setTitle:[data valueForKey:@"social"] forState:UIControlStateNormal];
    
    NSString *selection = [data valueForKey:@"selection"];
    
    if (selection.length > 0) {
        
        item.privacyUrl = [data valueForKey:@"insist"];
        
        item.citaPrivacy.hidden = NO;
        
        NSMutableAttributedString *privac = [[NSMutableAttributedString alloc] initWithString:selection attributes:@{
            NSFontAttributeName: [UIFont systemFontOfSize:14],
            NSForegroundColorAttributeName: UIColor.blackColor,
            NSUnderlineStyleAttributeName: @(NSUnderlineStyleSingle),
            NSUnderlineColorAttributeName: UIColor.blackColor
        }];
        
        [item.citaPrivacy setAttributedTitle:privac forState:UIControlStateNormal];
    } else {
        item.citaPrivacy.hidden = YES;
    }
    
    NSArray *blueprint = [data valueForKey:@"blueprint"];
    
    for (UIView *cview in item.citaStack.arrangedSubviews) {
        [cview removeFromSuperview];
        [item.citaStack removeArrangedSubview:cview];
    }
    
    for (NSDictionary *blue in blueprint) {
        
        NSTextAttachment *attach = [[NSTextAttachment alloc] init];
        attach.image = [UIImage imageNamed:@"citapoint"];
        
        NSString *dee = [blue valueForKey:@"dee"];
        
        NSString *important = [blue valueForKey:@"important"];
        
        NSString *deeimp = [NSString stringWithFormat:@"  %@: %@", dee, important];
        
        NSMutableAttributedString *citaAttr = [[NSMutableAttributedString alloc] initWithString:deeimp attributes:@{
            
                NSFontAttributeName: [UIFont systemFontOfSize:14],
                NSForegroundColorAttributeName: [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255.0 alpha:1]
        }];
        
        NSAttributedString *attachAttr = [NSAttributedString attributedStringWithAttachment:attach];
        
        [citaAttr insertAttributedString:attachAttr atIndex:0];
        
        UILabel *citalbl = [UILabel new];
        
        citalbl.attributedText = citaAttr;
        
        [item.citaStack addArrangedSubview:citalbl];
        
        [citalbl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(22);
        }];
    }
    
    return item;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *data = [self.size objectAtIndex:indexPath.section];

    NSString *existence = [NSString stringWithFormat:@"%@", [data valueForKey:@"existence"]];
    
    NSString *remedy = [NSString stringWithFormat:@"%@", [data valueForKey:@"remedy"]];
    
    if ([remedy hasPrefix:@"http"]) {
        
        CitaWebViewController *citavc = [[CitaWebViewController alloc] init];
        citavc.citaUrl = remedy;
        [self.navigationController pushViewController:citavc animated:YES];

        return;
    }
    
    CitaDetalController *citavc = [[CitaDetalController alloc] initWithCtold:existence];
    
    [self.navigationController pushViewController:citavc animated:YES];
    
}

- (UITableView *)ctableView {
    if (!_ctableView) {
        _ctableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _ctableView.delegate = self;
        _ctableView.dataSource = self;
        _ctableView.separatorStyle = UITableViewCellSeparatorStyleNone;
//        _ctableView.rowHeight = UITableViewRowAnimationAutomatic;
        _ctableView.rowHeight = UITableViewAutomaticDimension;
    }
    return _ctableView;
}

#pragma mark - GKPageListViewDelegate
- (UIView *)listView {
    return self.view;
}

- (UIScrollView *)listScrollView {
    return self.ctableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView * _Nonnull))callback {
    self.listScrollViewDidScroll = callback;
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
