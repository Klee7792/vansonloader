/**
 * VLRareOrbView - 4.x 悬浮球/头像球的发光视图（视觉重建）
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface VLRareOrbView : UIView

@property (nonatomic, strong, readonly) CALayer *bloomLayer;
@property (nonatomic, strong, readonly) CAGradientLayer *bloomGrad;
@property (nonatomic, strong, readonly) CALayer *bloomMask;
@property (nonatomic, strong, readonly) CALayer *specularLayer;
@property (nonatomic, strong, readonly) CAGradientLayer *specularGrad;
@property (nonatomic, strong, readonly) CALayer *specularMask;
@property (nonatomic, strong, readonly) CALayer *ribbonLayer;
@property (nonatomic, strong, readonly) CAGradientLayer *ribbonGrad;
@property (nonatomic, strong, readonly) CALayer *ribbonMask;
@property (nonatomic, strong, readonly) CALayer *marqueeClipLayer;
@property (nonatomic, strong, readonly) CAGradientLayer *marqueeConicLayer;

@property (nonatomic, assign) BOOL animationsEnabled;

- (void)startAnimating;
- (void)stopAnimating;

@end

NS_ASSUME_NONNULL_END
