#import <UIKit/UIKit.h>
#import <GameKit/GameKit.h>

@interface AppDelegate : UIResponder <UIApplicationDelegate, GKGameCenterControllerDelegate>
@property (strong, nonatomic) UIWindow *window;
@property (strong, nonatomic) UIViewController *rootVC;
@end

@implementation AppDelegate

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    self.rootVC = [[UIViewController alloc] init];
    self.rootVC.view.backgroundColor = [UIColor colorWithRed:0.12 green:0.35 blue:0.16 alpha:1.0];
    self.window.rootViewController = self.rootVC;
    [self.window makeKeyAndVisible];

    [self authenticateAndShowGameCenter];
    return YES;
}

- (void)authenticateAndShowGameCenter {
    GKLocalPlayer *localPlayer = [GKLocalPlayer localPlayer];
    localPlayer.authenticateHandler = ^(UIViewController *viewController, NSError *error) {
        if (viewController != nil) {
            [self.rootVC presentViewController:viewController animated:YES completion:nil];
        } else if (localPlayer.isAuthenticated) {
            GKGameCenterViewController *gcVC = [[GKGameCenterViewController alloc] init];
            if (gcVC != nil) {
                gcVC.gameCenterDelegate = self;
                [self.rootVC presentViewController:gcVC animated:YES completion:nil];
            }
        }
    };
}

- (void)gameCenterViewControllerDidFinish:(GKGameCenterViewController *)gameCenterViewController {
    [gameCenterViewController dismissViewControllerAnimated:YES completion:^{
        [self authenticateAndShowGameCenter];
    }];
}

@end

int main(int argc, char *argv[]) {
    @autoreleasepool {
        return UIApplicationMain(argc, argv, nil, NSStringFromClass([AppDelegate class]));
    }
}