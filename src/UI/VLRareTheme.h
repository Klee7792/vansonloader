/**
 * VLRareTheme - 4.x 视觉主题（基于 VansonHUDPro v4.2.2 元数据重建）
 * 仅还原视觉组件，不包含任何 Pro 功能。
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSNotificationName const VLRareThemeDidChangeNotification;

@interface VLRareTheme : NSObject

@property (class, readonly, strong) VLRareTheme *sharedTheme;

@property (nonatomic, strong, readonly) UIColor *accentCyan;
@property (nonatomic, strong, readonly) UIColor *accentIndigo;
@property (nonatomic, strong, readonly) UIColor *accentMagenta;
@property (nonatomic, strong, readonly) UIColor *accentViolet;
@property (nonatomic, strong, readonly) UIColor *onAccentTextColor;
@property (nonatomic, strong, readonly) UIColor *panelBackground;
@property (nonatomic, strong, readonly) UIColor *cardBackground;
@property (nonatomic, strong, readonly) UIColor *labelColor;

@property (nonatomic, assign) BOOL isLightTheme;

/// 主题/图标发生外部变化时调用，会发出 VLRareThemeDidChangeNotification
+ (void)reloadIconAndTheme;

@end

NS_ASSUME_NONNULL_END
