//
//  SceneDelegate.m
//  HighCopyTodayNews
//

#import "SceneDelegate.h"
#import "AppDelegate.h"
#import "TTTabBarController.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }
    UIWindow *window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
    window.backgroundColor = [UIColor whiteColor];
    window.rootViewController = [[TTTabBarController alloc] init];
    [window makeKeyAndVisible];
    self.window = window;

    // Parts of the app still look the window up through the application delegate.
    ((AppDelegate *)[UIApplication sharedApplication].delegate).window = window;
}

@end
