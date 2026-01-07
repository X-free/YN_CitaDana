//
//  TunaiSuperCardListView.m
//  CitaDana
//
//  Created by Flyer Free on 2025/10/15.
//

#import "TunaiSuperCardListView.h"
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>
#import <SDWebImage/SDWebImage.h>

@implementation TunaiSuperCardListView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = [UIColor clearColor];
        
        UILabel *citaLabel = [UILabel new];
        citaLabel.text = @"Loan supermarket";
        
        NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];

        if ([sun isEqualToString:@"2"]) {
            citaLabel.text = @"Supermarket pinjaman";

        }
        citaLabel.textAlignment = NSTextAlignmentCenter;
        citaLabel.numberOfLines = 0;
        citaLabel.font = [UIFont boldSystemFontOfSize:16];
        [self addSubview:citaLabel];
        citaLabel.textColor = [UIColor colorWithRed:51/255.0 green:51/255.0 blue:51/255. alpha:1];
        [citaLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(12);
            make.top.mas_equalTo(15);
        }];
        
        [self addSubview:self.citaCollection];
        [self.citaCollection mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(citaLabel.mas_bottom).offset(15);
            make.left.right.equalTo(self).inset(12);
            make.bottom.mas_equalTo(-5);
        }];
        
        [self.citaCollection registerNib:[UINib nibWithNibName:@"TunaiSuperCardList" bundle:[NSBundle mainBundle]] forCellWithReuseIdentifier:@"TunaiSuperCardList"];
        
    }
    return self;
}

- (void)setCitas:(NSArray<NSDictionary *> *)citas {
    _citas = citas;
    
    [self.citaCollection reloadData];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return _citas.count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    TunaiSuperCardList *item = [collectionView dequeueReusableCellWithReuseIdentifier:@"TunaiSuperCardList" forIndexPath:indexPath];
    
    NSDictionary *data = [self.citas objectAtIndex:indexPath.row];
    
    [item.citaIcon sd_setImageWithURL:[NSURL URLWithString:[data valueForKey:@"co"]]];
    
    item.citaLbl.text = [data valueForKey:@"operation"];
    item.citaPric.text = [data valueForKey:@"experiment"];
    
    item.citaDasy.text = [data valueForKey:@"compulsion"];
    item.citaRatL.text = [data valueForKey:@"revolution"];
    
    item.citaAppc.text = [data valueForKey:@"social"];
    
    return item;
    
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *data = [self.citas objectAtIndex:indexPath.row];

    NSString *worked = [NSString stringWithFormat:@"%@", [data valueForKey:@"worked"]];
    
    if (self.cardBlock) {
        self.cardBlock(worked);
    }
    
}

- (UICollectionView *)citaCollection {
    
    if (!_citaCollection) {
        UICollectionViewFlowLayout *flayout = [UICollectionViewFlowLayout new];
        flayout.scrollDirection = UICollectionViewScrollDirectionVertical;
        
        CGFloat fwidth = (UIScreen.mainScreen.bounds.size.width - 24);
        
        flayout.itemSize = CGSizeMake(fwidth, fwidth * 127/351.0);
                
        _citaCollection = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:flayout];
        _citaCollection.bounces = NO;
        _citaCollection.delegate = self;
        _citaCollection.dataSource = self;
        
    }
    return _citaCollection;
    
}



/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
