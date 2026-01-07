//
//  CitaWebViewController.m
//  CitaDana
//
//  Created by Flyer Free on 2025/9/29.
//

#import "CitaWebViewController.h"
#import <WebKit/WebKit.h>
#import <StoreKit/StoreKit.h>
#import <Masonry/Masonry.h>
#import <CitaDana-Swift.h>
#import "CitaDataPermiss.h"

//answer()关闭当前webview
//east(String url, String params)带参数页面跳转
//frost()回到首页，并关闭当前页
//growing() app store评分功能
//drift() 确认申请埋点调用方法

#define     kMXJSFunctionClose  @"answer"
#define     kMXJSFunctionJumpWithParam  @"east"
#define     kMXJSFunctionHome  @"frost"
#define     kMXJSFunctionScore  @"growing"
#define     kMXJSFunctionApply  @"drift"

@interface CitaWebViewController ()<WKNavigationDelegate, WKScriptMessageHandler, WKUIDelegate,NSURLConnectionDelegate,UIWebViewDelegate>

@property (weak, nonatomic) WKWebView *webView;
@property (weak, nonatomic) UIProgressView *progressView;
@property (weak, nonatomic) IBOutlet UIView *citaContent;

@property (nonatomic, strong) UIButton *backButton;

@end

@implementation CitaWebViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    
    // config
    WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];
    config.allowsInlineMediaPlayback = YES;
    config.mediaTypesRequiringUserActionForPlayback = WKAudiovisualMediaTypeAll;
    config.allowsPictureInPictureMediaPlayback = YES;
    
    // js preferences
    WKPreferences *preferences = [[WKPreferences alloc] init];
    preferences.javaScriptEnabled = YES;
    preferences.javaScriptCanOpenWindowsAutomatically = YES;
    config.preferences = preferences;
    
    WKUserContentController *userContent = [[WKUserContentController alloc] init];

    [userContent addScriptMessageHandler:self name:kMXJSFunctionClose];
    [userContent addScriptMessageHandler:self name:kMXJSFunctionJumpWithParam];
    [userContent addScriptMessageHandler:self name:kMXJSFunctionHome];

    [userContent addScriptMessageHandler:self name:kMXJSFunctionScore];
    [userContent addScriptMessageHandler:self name:kMXJSFunctionApply];
    
    config.userContentController = userContent;
    WKWebView *webView = [[WKWebView alloc] initWithFrame:self.view.bounds configuration:config];
    
    webView.navigationDelegate = self;
    webView.UIDelegate = self;
    if (self.citaUrl) {
        
        NSString *uri = self.citaUrl;

        NSString *babel = [[NSUserDefaults standardUserDefaults] stringForKey:@"babel"];
        
        if (!babel) {
            babel = @"";
        }
        
        if ([self.citaUrl containsString:@"?"]) {
            uri = [NSString stringWithFormat:@"%@&babel=%@", uri, babel];
        } else {
            uri = [NSString stringWithFormat:@"%@?babel=%@", uri, babel];
        }
        
        uri = [NSString stringWithFormat:@"%@&freely=%@", uri, @"1.0.0"];

        uri = [NSString stringWithFormat:@"%@&spoke=%@", uri, CitaDanaDataUpload.preferably];

        uri = [NSString stringWithFormat:@"%@&farmer=%@", uri, CitaDataPermiss.citacars];

        uri = [NSString stringWithFormat:@"%@&cars=%@", uri, CitaDataPermiss.citafarmer];

        uri = [NSString stringWithFormat:@"%@&talk=%@", uri, [UIDevice currentDevice].systemVersion];
        
        NSString *sun = [[NSUserDefaults standardUserDefaults] stringForKey:@"sun"];
        
        if (!sun) {
            sun = @"";
        }
            
        uri = [NSString stringWithFormat:@"%@&sun=%@", uri, sun];
        
        NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:uri]];
        
        [webView loadRequest:request];
        
    }
    webView.scrollView.bounces = NO;
    [self.citaContent addSubview:webView];
    self.webView = webView;
    [webView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.right.bottom.equalTo(self.view);
//        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(12);
        make.edges.equalTo(self.citaContent);
    }];
    
    UIProgressView *progressView = [[UIProgressView alloc] init];
    progressView.progress = 0;
    progressView.tintColor = [UIColor colorWithRed:0 green:97/255. blue:1 alpha:1];
    progressView.hidden = YES;
    [self.citaContent addSubview:progressView];
    self.progressView = progressView;
    [progressView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.equalTo(self.view);
        make.top.equalTo(self.citaContent);
        make.height.equalTo(@(2));
    }];
    
    // title
    [webView addObserver:self forKeyPath:@"title" options:NSKeyValueObservingOptionNew context:nil];
    // progress
    [webView addObserver:self forKeyPath:@"estimatedProgress" options:NSKeyValueObservingOptionNew context:nil];
    
    NSString *dee = @"Tunai Cita";

    UIButton *leftButton = [[UIButton alloc] init];
    
    [leftButton setImage:[UIImage imageNamed:@"citapopvc"] forState:UIControlStateNormal];
    
    [leftButton setTitle:[NSString stringWithFormat:@" %@", dee] forState:UIControlStateNormal];
        
    leftButton.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    
    [leftButton setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    
    [leftButton addTarget:self action:@selector(citaPopController) forControlEvents:UIControlEventTouchUpInside];

    self.backButton = leftButton;

    UIBarButtonItem *leftItem = [[UIBarButtonItem alloc] initWithCustomView:leftButton];

    self.navigationItem.leftBarButtonItem = leftItem;
    
}


- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary<NSKeyValueChangeKey,id> *)change context:(void *)context {
    if ([keyPath isEqualToString:@"title"]) {
        if (self.navigationController) {
//            self.title = self.webView.title;
            
            if (self.webView.title.length > 0) {
                
                
                [self.backButton setTitle:self.webView.title forState:UIControlStateNormal];;

                UIBarButtonItem *leftItem = [[UIBarButtonItem alloc] initWithCustomView:self.backButton];

                self.navigationItem.leftBarButtonItem = leftItem;
                
            }
            
        }
    } else if ([keyPath isEqualToString:@"estimatedProgress"]) {
        self.progressView.progress = self.webView.estimatedProgress;
        if (self.webView.estimatedProgress >= 1) {
            self.progressView.hidden = YES;
        }
    }
}


#pragma mark - <WKNavigationDelegate>
// start load
- (void)webView:(WKWebView *)webView didStartProvisionalNavigation:(WKNavigation *)navigation
{
    self.progressView.hidden = NO;
}
// load finish
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation
{
   self.progressView.hidden = YES;
}
// load fail
- (void)webView:(WKWebView *)webView didFailNavigation:(WKNavigation *)navigation withError:(NSError *)error
{
    self.progressView.hidden = YES;
}
- (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler {
    if (navigationAction.targetFrame == nil || navigationAction.navigationType == WKNavigationTypeLinkActivated) {
        [self.webView loadRequest:navigationAction.request];
    }
    
    decisionHandler(WKNavigationActionPolicyAllow);
}

- (void)userContentController:(WKUserContentController *)userContentController didReceiveScriptMessage:(WKScriptMessage *)message{
    // native
    NSArray *paramters = message.body;
    NSString *sea = nil;
    NSLog(@"----name: %@", message.name);
    if ([message.name isEqualToString:kMXJSFunctionJumpWithParam]) {
       // jump
       NSString *path = paramters[0];
        NSDictionary *pathParams = @{};
        if ([path hasPrefix:@"http"]) {
            
            CitaWebViewController *citaVc = [CitaWebViewController new];
            citaVc.citaUrl = path;
            [self.navigationController pushViewController:citaVc animated:YES];
            
            return;
        }
        
        NSString *told = [path componentsSeparatedByString:@"man?told="].lastObject;
        
        CitaDetalController *citavc = [[CitaDetalController alloc] initWithCtold:told];
        [self.navigationController pushViewController:citavc animated:YES];

        
   } else if ([message.name isEqualToString:kMXJSFunctionClose]) {

       [self.navigationController popViewControllerAnimated:YES];
    } else if ([message.name isEqualToString:kMXJSFunctionHome]) {
       
        [self.navigationController popToRootViewControllerAnimated:NO];
        
        [CitaDanaTool currentTopViewController].tabBarController.selectedIndex = 0;
        
    } else if ([message.name isEqualToString:kMXJSFunctionScore]) {
        // score
        [SKStoreReviewController requestReview];
    } else if ([message.name isEqualToString:kMXJSFunctionApply]) {
       
        [CitaDanaDataUpload citaDanEventWithOneself:@"9" several:[NSString stringWithFormat:@"%f", self.several] rock:@""];

    }
}

- (void)citaPopController {
    if ([self.webView canGoBack]) {
        [self.webView goBack];
        return;
    }
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)dealloc {
    [self.webView stopLoading];
    [self.webView.configuration.userContentController removeAllUserScripts];
    self.webView.UIDelegate = nil;
    self.webView.navigationDelegate = nil;
    
    [self.webView removeObserver:self forKeyPath:@"title"];
    [self.webView removeObserver:self forKeyPath:@"estimatedProgress"];
    
    self.webView = nil;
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
