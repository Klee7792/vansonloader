#import "VLRareTheme.h"

NSNotificationName const VLRareThemeDidChangeNotification = @"VLRareThemeDidChangeNotification";

@implementation VLRareTheme

+ (instancetype)sharedTheme {
    static VLRareTheme *theme = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        theme = [[VLRareTheme alloc] init];
    });
    return theme;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _isLightTheme = NO;
    }
    return self;
}

- (UIColor *)accentCyan {
    return [UIColor colorWithRed:0.18 green:0.96 blue:0.86 alpha:1.0];
}

- (UIColor *)accentIndigo {
    return [UIColor colorWithRed:0.56 green:0.38 blue:1.00 alpha:1.0];
}

- (UIColor *)accentMagenta {
    return [UIColor colorWithRed:0.98 green:0.36 blue:0.66 alpha:1.0];
}

- (UIColor *)accentViolet {
    return [UIColor colorWithRed:0.66 green:0.46 blue:1.00 alpha:1.0];
}

- (UIColor *)onAccentTextColor {
    return [UIColor colorWithRed:0.03 green:0.05 blue:0.07 alpha:1.0];
}

- (UIColor *)panelBackground {
    return self.isLightTheme
        ? [UIColor colorWithWhite:0.97 alpha:0.97]
        : [UIColor colorWithRed:0.040 green:0.043 blue:0.060 alpha:0.97];
}

- (UIColor *)cardBackground {
    return self.isLightTheme
        ? [UIColor colorWithWhite:1.0 alpha:0.86]
        : [UIColor colorWithRed:0.075 green:0.080 blue:0.105 alpha:0.92];
}

- (UIColor *)labelColor {
    return self.isLightTheme
        ? [UIColor colorWithWhite:0.12 alpha:1.0]
        : [UIColor colorWithRed:0.90 green:0.96 blue:0.98 alpha:1.0];
}

+ (void)reloadIconAndTheme {
    [[NSNotificationCenter defaultCenter] postNotificationName:VLRareThemeDidChangeNotification
                                                        object:[self sharedTheme]];
}

@end
