#import "VLRareEdgeGlowView.h"
#import "VLRareTheme.h"
#include <math.h>

@implementation VLRareEdgeGlowView
@synthesize glowColor = _glowColor;

- (instancetype)initWithFrame:(CGRect)frame {
    return [self initWithFrame:frame color:nil];
}

- (instancetype)initWithFrame:(CGRect)frame color:(UIColor *)color {
    self = [super initWithFrame:frame];
    if (self) {
        _glowColor = color ?: [VLRareTheme sharedTheme].accentCyan;
        _glowWidth = 2.0;
        self.backgroundColor = [UIColor clearColor];
        self.userInteractionEnabled = NO;

        _gradientLayer = [CAGradientLayer layer];
        _gradientLayer.startPoint = CGPointMake(0, 0);
        _gradientLayer.endPoint = CGPointMake(1, 1);
        [self updateGradientColors];
        [self.layer addSublayer:_gradientLayer];

        _maskLayer = [CAShapeLayer layer];
        _maskLayer.fillColor = [UIColor clearColor].CGColor;
        _maskLayer.strokeColor = [UIColor whiteColor].CGColor;
        _maskLayer.lineWidth = _glowWidth;
        _gradientLayer.mask = _maskLayer;
    }
    return self;
}

- (void)updateGradientColors {
    UIColor *c = _glowColor ?: [VLRareTheme sharedTheme].accentCyan;
    _gradientLayer.colors = @[(id)[c colorWithAlphaComponent:0.0].CGColor,
                              (id)c.CGColor,
                              (id)[[VLRareTheme sharedTheme].accentViolet colorWithAlphaComponent:0.9].CGColor,
                              (id)[c colorWithAlphaComponent:0.0].CGColor];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGRect b = self.bounds;
    self.gradientLayer.frame = b;
    CGFloat radius = MIN(MIN(CGRectGetWidth(b), CGRectGetHeight(b)) / 2.0, 14.0);
    UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(b, _glowWidth, _glowWidth)
                                                    cornerRadius:MAX(0, radius - _glowWidth)];
    self.maskLayer.path = path.CGPath;
    self.maskLayer.lineWidth = _glowWidth;
}

- (void)setGlowColor:(UIColor *)glowColor {
    _glowColor = glowColor;
    [self updateGradientColors];
}

- (void)setGlowWidth:(CGFloat)glowWidth {
    _glowWidth = MAX(0.5, glowWidth);
    self.maskLayer.lineWidth = _glowWidth;
    [self setNeedsLayout];
}

- (void)startAnimating {
    [self stopAnimating];
    CABasicAnimation *anim = [CABasicAnimation animationWithKeyPath:@"colors"];
    UIColor *c = _glowColor ?: [VLRareTheme sharedTheme].accentCyan;
    anim.fromValue = @[(id)[c colorWithAlphaComponent:0.0].CGColor,
                       (id)[c colorWithAlphaComponent:0.2].CGColor,
                       (id)[c colorWithAlphaComponent:0.2].CGColor,
                       (id)[c colorWithAlphaComponent:0.0].CGColor];
    anim.toValue = @[(id)[c colorWithAlphaComponent:0.0].CGColor,
                     (id)c.CGColor,
                     (id)[[VLRareTheme sharedTheme].accentViolet colorWithAlphaComponent:0.9].CGColor,
                     (id)[c colorWithAlphaComponent:0.0].CGColor];
    anim.duration = 2.2;
    anim.autoreverses = YES;
    anim.repeatCount = HUGE_VALF;
    [self.gradientLayer addAnimation:anim forKey:@"vl_edge_flow"];
}

- (void)stopAnimating {
    [self.gradientLayer removeAnimationForKey:@"vl_edge_flow"];
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) [self startAnimating]; else [self stopAnimating];
}

@end
