#import "VLStudioCard.h"
#import "VLRareTheme.h"

@implementation VLStudioCard

+ (UIView *)createStudioCardAtFrame:(CGRect)frame {
    UIView *card = [[UIView alloc] initWithFrame:frame];
    card.layer.cornerRadius = 14;
    card.layer.borderWidth = 1;
    card.layer.borderColor = [[VLRareTheme sharedTheme].accentCyan colorWithAlphaComponent:0.28].CGColor;
    card.layer.shadowColor = [VLRareTheme sharedTheme].accentIndigo.CGColor;
    card.layer.shadowRadius = 10;
    card.layer.shadowOpacity = 0.22;
    card.layer.shadowOffset = CGSizeZero;
    card.layer.masksToBounds = NO;

    UIVisualEffectView *blur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleDark]];
    blur.frame = card.bounds;
    blur.layer.cornerRadius = 14;
    blur.clipsToBounds = YES;
    blur.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    blur.userInteractionEnabled = NO;
    [card insertSubview:blur atIndex:0];
    return card;
}

+ (void)applyCyberBracketsToView:(UIView *)view color:(UIColor *)color length:(CGFloat)length {
    if (!view) return;
    UIColor *accent = color ?: [VLRareTheme sharedTheme].accentCyan;
    CGFloat len = length > 0 ? length : 10;

    // 移除旧括号，避免重复调用叠加
    for (CALayer *sub in [NSArray arrayWithArray:view.layer.sublayers]) {
        if ([[sub valueForKey:@"vl_cyber_bracket"] boolValue]) [sub removeFromSuperlayer];
    }

    CGRect b = view.bounds;
    CGFloat inset = 2;
    NSArray<NSValue *> *corners = @[
        [NSValue valueWithCGPoint:CGPointMake(inset, inset)],
        [NSValue valueWithCGPoint:CGPointMake(CGRectGetMaxX(b) - inset, inset)],
        [NSValue valueWithCGPoint:CGPointMake(inset, CGRectGetMaxY(b) - inset)],
        [NSValue valueWithCGPoint:CGPointMake(CGRectGetMaxX(b) - inset, CGRectGetMaxY(b) - inset)],
    ];
    NSArray<NSNumber *> *sx = @[@1, @-1, @1, @-1];
    NSArray<NSNumber *> *sy = @[@1, @1, @-1, @-1];

    for (NSInteger i = 0; i < corners.count; i++) {
        CGPoint p = corners[i].CGPointValue;
        CGFloat dx = sx[i].floatValue * len;
        CGFloat dy = sy[i].floatValue * len;
        UIBezierPath *path = [UIBezierPath new];
        [path moveToPoint:CGPointMake(p.x + dx, p.y)];
        [path addLineToPoint:p];
        [path addLineToPoint:CGPointMake(p.x, p.y + dy)];

        CAShapeLayer *layer = [CAShapeLayer layer];
        layer.path = path.CGPath;
        layer.strokeColor = accent.CGColor;
        layer.lineWidth = 1.5;
        layer.fillColor = [UIColor clearColor].CGColor;
        layer.lineCap = kCALineCapRound;
        [layer setValue:@YES forKey:@"vl_cyber_bracket"];
        [view.layer addSublayer:layer];
    }
}

@end
