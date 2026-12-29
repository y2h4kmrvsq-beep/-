#import <UIKit/UIKit.h>

static UIViewController *topController(void) {
    UIWindow *window = nil;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:[UIWindowScene class]]) continue;
        for (UIWindow *w in ((UIWindowScene *)scene).windows) {
            if (w.isKeyWindow) window = w;
        }
    }
    UIViewController *vc = window.rootViewController;
    while (vc.presentedViewController) vc = vc.presentedViewController;
    return vc;
}

__attribute__((constructor))
static void welcomeInit(void) {
    __block BOOL shown = NO;
    [[NSNotificationCenter defaultCenter]
        addObserverForName:UIApplicationDidBecomeActiveNotification
                    object:nil
                     queue:NSOperationQueue.mainQueue
                usingBlock:^(NSNotification *note) {
        if (shown) return;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC),
                       dispatch_get_main_queue(), ^{
            UIViewController *vc = topController();
            if (!vc || shown) return;
            shown = YES;

            // غيّر العنوان والرسالة من هنا
            UIAlertController *alert = [UIAlertController
                alertControllerWithTitle:@"أهلاً وسهلاً 👋"
                                 message:@"نورت التطبيق"
                          preferredStyle:UIAlertControllerStyleAlert];
            [alert addAction:[UIAlertAction actionWithTitle:@"حسابي تلگرام"
                                                      style:UIAlertActionStyleDefault
                                                    handler:^(UIAlertAction *action) {
                // بدّل USERNAME بيوزرك بدون @
                NSURL *url = [NSURL URLWithString:@"https://t.me/v18gr"];
                [UIApplication.sharedApplication openURL:url options:@{} completionHandler:nil];
            }]];
            [alert addAction:[UIAlertAction actionWithTitle:@"شكراً"
                                                      style:UIAlertActionStyleDefault
                                                    handler:nil]];
            [vc presentViewController:alert animated:YES completion:nil];
        });
    }];
}
