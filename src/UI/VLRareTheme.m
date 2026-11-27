#import "VLRareTheme.h"

NSNotificationName const VLRareThemeDidChangeNotification = @"VLRareThemeDidChangeNotification";

static BOOL sVLIsLightTheme = NO;
static CGFloat sVLPanelOpacity = 1.0;

@implementation VLRareTheme

+ (BOOL)isLightTheme { return sVLIsLightTheme; }
+ (void)setLightTheme:(BOOL)light {
    if (sVLIsLightTheme == light) return;
    sVLIsLightTheme = light;
    [self reloadIconAndTheme];
}
+ (CGFloat)panelOpacity { return sVLPanelOpacity; }
+ (void)setPanelOpacity:(CGFloat)alpha {
    sVLPanelOpacity = MAX(0.15, MIN(1.0, alpha));
    [self reloadIconAndTheme];
}

#pragma mark - 从 dylib 常量池还原的色值

static UIColor *VLPick(BOOL light, UIColor *lightColor, UIColor *darkColor) {
    return light ? lightColor : darkColor;
}

+ (UIColor *)obsidianPanelColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.953 green:0.961 blue:0.976 alpha:sVLPanelOpacity],
                  [UIColor colorWithRed:0.039 green:0.047 blue:0.067 alpha:sVLPanelOpacity]);
}

+ (UIColor *)obsidianSurfaceColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:1.000 green:1.000 blue:1.000 alpha:0.94],
                  [UIColor colorWithRed:0.075 green:0.086 blue:0.122 alpha:0.92]);
}

+ (UIColor *)obsidianElevatedColor {
    // 暗色分支在方法体里用 0.11 / 0.125 / 0.176 / 0.96
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.937 green:0.949 blue:0.973 alpha:0.96],
                  [UIColor colorWithRed:0.110 green:0.125 blue:0.176 alpha:0.96]);
}

+ (UIColor *)inputBackgroundColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.945 green:0.957 blue:0.980 alpha:1.0],
                  [UIColor colorWithRed:0.055 green:0.067 blue:0.098 alpha:0.96]);
}

+ (UIColor *)chromeBarColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.973 green:0.980 blue:0.992 alpha:0.95],
                  [UIColor colorWithRed:0.051 green:0.063 blue:0.090 alpha:0.94]);
}

+ (UIColor *)accentIndigo {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.329 green:0.322 blue:0.965 alpha:1.0],
                  [UIColor colorWithRed:0.471 green:0.475 blue:1.000 alpha:1.0]);
}

+ (UIColor *)accentCyan {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.031 green:0.569 blue:0.698 alpha:1.0],
                  [UIColor colorWithRed:0.176 green:0.831 blue:0.749 alpha:1.0]);
}

+ (UIColor *)accentMagenta {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.859 green:0.153 blue:0.467 alpha:1.0],
                  [UIColor colorWithRed:0.957 green:0.447 blue:0.714 alpha:1.0]);
}

+ (UIColor *)accentViolet {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.486 green:0.227 blue:0.929 alpha:1.0],
                  [UIColor colorWithRed:0.655 green:0.545 blue:0.980 alpha:1.0]);
}

+ (UIColor *)hairlineStroke {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:1.000 green:1.000 blue:1.000 alpha:0.10],
                  [UIColor colorWithRed:0.060 green:0.090 blue:0.160 alpha:0.18]);
}

+ (UIColor *)specularTopEdge {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:1.000 green:1.000 blue:1.000 alpha:0.18],
                  [UIColor colorWithRed:0.180 green:0.850 blue:0.180 alpha:0.85]);
}

+ (UIColor *)successColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.063 green:0.725 blue:0.506 alpha:1.0],
                  [UIColor colorWithRed:0.204 green:0.827 blue:0.600 alpha:1.0]);
}

+ (UIColor *)warningColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.851 green:0.467 blue:0.024 alpha:1.0],
                  [UIColor colorWithRed:0.984 green:0.749 blue:0.141 alpha:1.0]);
}

+ (UIColor *)dangerColor {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.882 green:0.114 blue:0.282 alpha:1.0],
                  [UIColor colorWithRed:0.984 green:0.443 blue:0.522 alpha:1.0]);
}

+ (UIColor *)textPrimary {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.067 green:0.094 blue:0.153 alpha:1.0],
                  [UIColor colorWithRed:0.953 green:0.961 blue:0.980 alpha:1.0]);
}

+ (UIColor *)textSecondary {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.392 green:0.455 blue:0.545 alpha:1.0],
                  [UIColor colorWithRed:0.612 green:0.647 blue:0.722 alpha:1.0]);
}

+ (UIColor *)textTertiary {
    return VLPick(sVLIsLightTheme,
                  [UIColor colorWithRed:0.580 green:0.639 blue:0.722 alpha:1.0],
                  [UIColor colorWithRed:0.431 green:0.467 blue:0.545 alpha:1.0]);
}

+ (UIColor *)onAccentTextColor {
    return sVLIsLightTheme ? [UIColor whiteColor]
                           : [UIColor colorWithRed:0.031 green:0.031 blue:0.055 alpha:1.0];
}

+ (UIFont *)uiFontOfSize:(CGFloat)size weight:(NSInteger)weight {
    UIFontWeight w = UIFontWeightRegular;
    if (weight >= 3) w = UIFontWeightSemibold;
    else if (weight == 2) w = UIFontWeightMedium;
    else if (weight == 1) w = UIFontWeightRegular;
    return [UIFont systemFontOfSize:size weight:w];
}

+ (UIFont *)monoFontOfSize:(CGFloat)size weight:(NSInteger)weight {
    UIFontWeight w = (weight >= 3) ? UIFontWeightSemibold : UIFontWeightRegular;
    if (@available(iOS 8.2, *)) {
        UIFontDescriptor *d = [[UIFontDescriptor fontDescriptorWithName:@"Menlo"
                                                                    size:size]
                               fontDescriptorWithSymbolicTraits:(w >= UIFontWeightSemibold ? UIFontDescriptorTraitBold : 0)];
        if (d) return [UIFont fontWithDescriptor:d size:size];
    }
    return [UIFont fontWithName:@"Menlo" size:size] ?: [UIFont systemFontOfSize:size weight:w];
}

+ (void)reloadIconAndTheme {
    [[NSNotificationCenter defaultCenter] postNotificationName:VLRareThemeDidChangeNotification
                                                        object:self];
}

#pragma mark - 兼容访问器

+ (instancetype)sharedTheme {
    static VLRareTheme *theme = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{ theme = [[VLRareTheme alloc] init]; });
    return theme;
}

- (UIColor *)accentCyan { return [VLRareTheme accentCyan]; }
- (UIColor *)accentIndigo { return [VLRareTheme accentIndigo]; }
- (UIColor *)accentMagenta { return [VLRareTheme accentMagenta]; }
- (UIColor *)accentViolet { return [VLRareTheme accentViolet]; }
- (UIColor *)onAccentTextColor { return [VLRareTheme onAccentTextColor]; }
- (UIColor *)panelBackground { return [VLRareTheme obsidianPanelColor]; }
- (UIColor *)cardBackground { return [VLRareTheme obsidianSurfaceColor]; }
- (UIColor *)labelColor { return [VLRareTheme textPrimary]; }

@end
