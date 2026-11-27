/**
 * VLRareEdgeGlowView - 4.x 卡片边缘流光（视觉重建）
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface VLRareEdgeGlowView : UIView

@property (nonatomic, strong, readonly) CAGradientLayer *gradientLayer;
@property (nonatomic, strong, readonly) CAShapeLayer *maskLayer;
@property (nonatomic, strong, readonly) UIColor *glowColor;
@property (nonatomic, assign) CGFloat glowWidth;

- (instancetype)initWithFrame:(CGRect)frame color:(nullable UIColor *)color;
- (void)startAnimating;
- (void)stopAnimating;

@end

NS_ASSUME_NONNULL_END
