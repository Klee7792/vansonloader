#import "VLRareOrbView.h"
#import "VLRareTheme.h"
#include <math.h>

@implementation VLRareOrbView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _animationsEnabled = YES;
        self.backgroundColor = [UIColor clearColor];
        self.layer.cornerRadius = MIN(frame.size.width, frame.size.height) / 2.0;
        self.clipsToBounds = NO;

        UIColor *cyan = [VLRareTheme sharedTheme].accentCyan;
        UIColor *violet = [VLRareTheme sharedTheme].accentViolet;

        _bloomLayer = [CALayer layer];
        _bloomLayer.cornerRadius = self.layer.cornerRadius;
        _bloomLayer.shadowColor = cyan.CGColor;
        _bloomLayer.shadowRadius = 12;
        _bloomLayer.shadowOpacity = 0.55;
        [self.layer insertSublayer:_bloomLayer atIndex:0];

        _bloomGrad = [CAGradientLayer layer];
        _bloomGrad.colors = @[(id)[cyan colorWithAlphaComponent:0.05].CGColor,
                              (id)[cyan colorWithAlphaComponent:0.00].CGColor];
        _bloomGrad.cornerRadius = self.layer.cornerRadius;
        [_bloomLayer addSublayer:_bloomGrad];

        _bloomMask = [CALayer layer];
        _bloomMask.backgroundColor = [UIColor whiteColor].CGColor;
        _bloomMask.cornerRadius = self.layer.cornerRadius;

        _specularLayer = [CALayer layer];
        _specularLayer.masksToBounds = YES;
        _specularLayer.cornerRadius = self.layer.cornerRadius;
        [self.layer addSublayer:_specularLayer];

        _specularGrad = [CAGradientLayer layer];
        _specularGrad.colors = @[(id)[[UIColor whiteColor] colorWithAlphaComponent:0.28].CGColor,
                                 (id)[[UIColor whiteColor] colorWithAlphaComponent:0.0].CGColor];
        _specularGrad.locations = @[@0.0, @0.55];
        [_specularLayer addSublayer:_specularGrad];

        _specularMask = [CALayer layer];
        _specularMask.backgroundColor = [UIColor whiteColor].CGColor;

        _ribbonLayer = [CALayer layer];
        _ribbonLayer.masksToBounds = YES;
        _ribbonLayer.cornerRadius = self.layer.cornerRadius;
        [self.layer addSublayer:_ribbonLayer];

        _ribbonGrad = [CAGradientLayer layer];
        _ribbonGrad.colors = @[(id)[cyan colorWithAlphaComponent:0.0].CGColor,
                               (id)[violet colorWithAlphaComponent:0.35].CGColor,
                               (id)[cyan colorWithAlphaComponent:0.0].CGColor];
        _ribbonGrad.startPoint = CGPointMake(0, 0.5);
        _ribbonGrad.endPoint = CGPointMake(1, 0.5);
        [_ribbonLayer addSublayer:_ribbonGrad];

        _ribbonMask = [CALayer layer];
        _ribbonMask.backgroundColor = [UIColor whiteColor].CGColor;

        _marqueeClipLayer = [CALayer layer];
        _marqueeClipLayer.masksToBounds = YES;
        _marqueeClipLayer.cornerRadius = self.layer.cornerRadius;
        [self.layer addSublayer:_marqueeClipLayer];

        _marqueeConicLayer = [CAGradientLayer layer];
        _marqueeConicLayer.type = kCAGradientLayerConic;
        _marqueeConicLayer.colors = @[(id)[cyan colorWithAlphaComponent:0.0].CGColor,
                                      (id)[cyan colorWithAlphaComponent:0.6].CGColor,
                                      (id)[violet colorWithAlphaComponent:0.6].CGColor,
                                      (id)[cyan colorWithAlphaComponent:0.0].CGColor];
        [_marqueeClipLayer addSublayer:_marqueeConicLayer];

        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(onThemeChanged)
                                                     name:VLRareThemeDidChangeNotification
                                                   object:nil];
    }
    return self;
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self stopAnimating];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGRect b = self.bounds;
    CGFloat r = MIN(CGRectGetWidth(b), CGRectGetHeight(b)) / 2.0;
    self.layer.cornerRadius = r;

    _bloomLayer.frame = b;
    _bloomLayer.cornerRadius = r;
    _bloomGrad.frame = b;
    _bloomGrad.cornerRadius = r;
    _bloomMask.frame = b;
    _bloomMask.cornerRadius = r;

    _specularLayer.frame = b;
    _specularLayer.cornerRadius = r;
    _specularGrad.frame = CGRectMake(0, 0, CGRectGetWidth(b), CGRectGetHeight(b) * 0.7);
    _specularMask.frame = _specularGrad.bounds;
    _specularGrad.mask = _specularMask;

    _ribbonLayer.frame = b;
    _ribbonLayer.cornerRadius = r;
    _ribbonGrad.frame = CGRectMake(0, CGRectGetHeight(b) * 0.35, CGRectGetWidth(b), CGRectGetHeight(b) * 0.5);
    _ribbonMask.frame = _ribbonGrad.bounds;
    _ribbonGrad.mask = _ribbonMask;

    _marqueeClipLayer.frame = CGRectInset(b, 2, 2);
    _marqueeClipLayer.cornerRadius = MAX(0, r - 2);
    _marqueeConicLayer.frame = _marqueeClipLayer.bounds;
}

- (void)onThemeChanged {
    UIColor *cyan = [VLRareTheme sharedTheme].accentCyan;
    UIColor *violet = [VLRareTheme sharedTheme].accentViolet;
    _bloomLayer.shadowColor = cyan.CGColor;
    _bloomGrad.colors = @[(id)[cyan colorWithAlphaComponent:0.05].CGColor,
                          (id)[cyan colorWithAlphaComponent:0.0].CGColor];
    _ribbonGrad.colors = @[(id)[cyan colorWithAlphaComponent:0.0].CGColor,
                           (id)[violet colorWithAlphaComponent:0.35].CGColor,
                           (id)[cyan colorWithAlphaComponent:0.0].CGColor];
}

- (void)startAnimating {
    if (!_animationsEnabled) return;
    [self stopAnimating];

    CABasicAnimation *spin = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
    spin.fromValue = @0;
    spin.toValue = @(M_PI * 2);
    spin.duration = 3.0;
    spin.repeatCount = HUGE_VALF;
    [_marqueeConicLayer addAnimation:spin forKey:@"vl_marquee_spin"];

    CABasicAnimation *pulse = [CABasicAnimation animationWithKeyPath:@"shadowOpacity"];
    pulse.fromValue = @0.35;
    pulse.toValue = @0.75;
    pulse.duration = 1.4;
    pulse.autoreverses = YES;
    pulse.repeatCount = HUGE_VALF;
    [_bloomLayer addAnimation:pulse forKey:@"vl_bloom_pulse"];
}

- (void)stopAnimating {
    [_marqueeConicLayer removeAnimationForKey:@"vl_marquee_spin"];
    [_bloomLayer removeAnimationForKey:@"vl_bloom_pulse"];
}

- (void)didMoveToWindow {
    [super didMoveToWindow];
    if (self.window) [self startAnimating]; else [self stopAnimating];
}

@end
