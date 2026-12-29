//
//  KillControlC.h
//  KillControl
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// For classes that some versions of iOS don't have. Linking to one normally would stop the tweak loading there.
/// Only use them behind an `#available` check.
#define KC_WEAK_CLASS __attribute__((weak_import))

#pragma mark - Applications

@interface SBApplication : NSObject
@property (nonatomic, readonly, nullable) NSString *bundleIdentifier;
@end

@interface SBWindowScene : UIWindowScene
@end

@interface SpringBoard : UIApplication
/// From iOS 16.
- (nullable SBWindowScene *)embeddedDisplayWindowScene;
- (BOOL)launchApplicationWithIdentifier:(NSString *)identifier suspended:(BOOL)suspended;
@end

@interface SBMediaController : NSObject
+ (nullable instancetype)sharedInstance;
- (nullable SBApplication *)nowPlayingApplication;
- (BOOL)isPaused;
@end

#pragma mark - App switcher

/// An app, or one of its windows.
@interface SBDisplayItem : NSObject
@property (nonatomic, readonly, nullable) NSString *bundleIdentifier;
+ (nullable instancetype)applicationDisplayItemWithBundleIdentifier:(NSString *)bundleIdentifier sceneIdentifier:(NSString *)sceneIdentifier;
@end

/// A card in the app switcher. On iPad, it can have more than one app.
@interface SBAppLayout : NSObject
- (nullable NSArray<SBDisplayItem *> *)allItems;
@end

@protocol SBAppSwitching <NSObject>
- (nullable NSArray<SBAppLayout *> *)recentAppLayouts;
- (void)_removeAppLayout:(SBAppLayout *)layout forReason:(long long)reason;
- (void)_addAppLayoutToFront:(SBAppLayout *)layout;
@optional
/// From iOS 16.
- (void)addAppLayoutForDisplayItem:(SBDisplayItem *)item windowScene:(nullable SBWindowScene *)scene completion:(nullable void (^)(void))completion NS_SWIFT_DISABLE_ASYNC;
/// Before iOS 16.
- (void)addAppLayoutForDisplayItem:(SBDisplayItem *)item completion:(nullable void (^)(void))completion NS_SWIFT_DISABLE_ASYNC;
@end

/// The app switcher, from iOS 16. It was called `SBMainSwitcherViewController` before.
KC_WEAK_CLASS @interface SBMainSwitcherControllerCoordinator : NSObject <SBAppSwitching>
+ (nullable instancetype)sharedInstanceIfExists;
@end

@interface SBFluidSwitcherViewController : UIViewController
@end

/// The view of a card.
@interface SBFluidSwitcherItemContainer : UIView
@property (nonatomic, readonly, nullable) SBAppLayout *appLayout;
@end

/// The name and icon of an app above its card.
@interface SBFluidSwitcherSpaceTitleItem : NSObject
@property (nonatomic, readonly, nullable) SBDisplayItem *displayItem;
@property (nonatomic, readonly, nullable) NSString *titleText;
@end

@interface SBFluidSwitcherItemContainerHeaderView : UIView
@property (nonatomic, readonly, nullable) NSArray<SBFluidSwitcherSpaceTitleItem *> *titleItems;
@end

#pragma mark - Locking

@interface SBLockScreenManager : NSObject
@end

@interface SBLockHardwareButtonActions : NSObject
@end

NS_ASSUME_NONNULL_END
