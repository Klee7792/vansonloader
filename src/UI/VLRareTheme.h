/**
 * VLRareTheme - VansonHUD Pro 4.2.2 视觉主题
 *
 * 色值不是目测：从 VansonHUDPro_v4.2.2.dylib 的 +[VLRareTheme ...]
 * 方法体中反汇编 arm64 指令，读取常量池里的 double 得到。
 * 仅还原视觉，不包含任何 Pro 功能。
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

FOUNDATION_EXPORT NSNotificationName const VLRareThemeDidChangeNotification;

@interface VLRareTheme : NSObject

// 与官方 dylib 一致的类方法接口
+ (BOOL)isLightTheme;
+ (void)setLightTheme:(BOOL)light;
+ (CGFloat)panelOpacity;
+ (void)setPanelOpacity:(CGFloat)alpha;

+ (UIColor *)obsidianPanelColor;
+ (UIColor *)obsidianSurfaceColor;
+ (UIColor *)obsidianElevatedColor;
+ (UIColor *)inputBackgroundColor;
+ (UIColor *)chromeBarColor;
+ (UIColor *)accentIndigo;
+ (UIColor *)accentCyan;
+ (UIColor *)accentMagenta;
+ (UIColor *)accentViolet;
+ (UIColor *)hairlineStroke;
+ (UIColor *)specularTopEdge;
+ (UIColor *)successColor;
+ (UIColor *)warningColor;
+ (UIColor *)dangerColor;
+ (UIColor *)textPrimary;
+ (UIColor *)textSecondary;
+ (UIColor *)textTertiary;
+ (UIColor *)onAccentTextColor;

+ (UIFont *)uiFontOfSize:(CGFloat)size weight:(NSInteger)weight;
+ (UIFont *)monoFontOfSize:(CGFloat)size weight:(NSInteger)weight;
+ (void)reloadIconAndTheme;

// 兼容 4.x 分支里已写好的组件代码
@property (class, readonly, strong) VLRareTheme *sharedTheme;
@property (nonatomic, strong, readonly) UIColor *accentCyan;
@property (nonatomic, strong, readonly) UIColor *accentIndigo;
@property (nonatomic, strong, readonly) UIColor *accentMagenta;
@property (nonatomic, strong, readonly) UIColor *accentViolet;
@property (nonatomic, strong, readonly) UIColor *onAccentTextColor;
@property (nonatomic, strong, readonly) UIColor *panelBackground;
@property (nonatomic, strong, readonly) UIColor *cardBackground;
@property (nonatomic, strong, readonly) UIColor *labelColor;

@end

NS_ASSUME_NONNULL_END
