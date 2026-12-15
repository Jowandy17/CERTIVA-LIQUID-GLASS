#import <UIKit/UIKit.h>
#import <Foundation/Foundation.h>

static void CERTIVAApplyGlass(void) {
    NSString *bundle = NSBundle.mainBundle.bundleIdentifier;
    if (![bundle isEqualToString:@"net.whatsapp.WhatsApp"]) return;

    if (@available(iOS 15.0, *)) {
        UINavigationBarAppearance *nav = [[UINavigationBarAppearance alloc] init];
        [nav configureWithTransparentBackground];
        nav.backgroundEffect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterial];
        nav.backgroundColor = UIColor.clearColor;
        nav.shadowColor = UIColor.clearColor;
        UINavigationBar.appearance.standardAppearance = nav;
        UINavigationBar.appearance.scrollEdgeAppearance = nav;
        UINavigationBar.appearance.compactAppearance = nav;

        UITabBarAppearance *tab = [[UITabBarAppearance alloc] init];
        [tab configureWithTransparentBackground];
        tab.backgroundEffect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterial];
        tab.backgroundColor = UIColor.clearColor;
        tab.shadowColor = UIColor.clearColor;
        UITabBar.appearance.standardAppearance = tab;
        UITabBar.appearance.scrollEdgeAppearance = tab;
    }
}

%ctor {
    @autoreleasepool {
        if ([NSBundle.mainBundle.bundleIdentifier isEqualToString:@"net.whatsapp.WhatsApp"]) {
            dispatch_async(dispatch_get_main_queue(), ^{
                CERTIVAApplyGlass();
                [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) {
                    CERTIVAApplyGlass();
                }];
            });
        }
    }
}
