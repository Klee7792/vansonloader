#import "VLRareToastPill.h"
#import "VLRareTheme.h"

@implementation VLRareToastPill

- (instancetype)initWithText:(NSString *)text {
    CGSize size = [text sizeWithAttributes:@{NSFontAttributeName: [UIFont boldSystemFontOfSize:12]}];
    CGFloat w = MIN([UIScreen mainScreen].bounds.size.width - 40, size.width + 36);
    self = [super initWithFrame:CGRectMake(0, 0, w, 34)];
    if (self) {
        self.layer.cornerRadius = 17;
        self.layer.borderWidth = 1;
        self.layer.borderColor = [VLRareTheme sharedTheme].accentCyan.CGColor;
        self.clipsToBounds = YES;

        UIBlurEffect *effect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleDark];
        _blurView = [[UIVisualEffectView alloc] initWithEffect:effect];
        _blurView.frame = self.bounds;
        _blurView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self addSubview:_blurView];

        _label = [[UILabel alloc] initWithFrame:CGRectMake(14, 0, w - 28, 34)];
        _label.text = text;
        _label.textColor = [VLRareTheme sharedTheme].accentCyan;
        _label.font = [UIFont boldSystemFontOfSize:12];
        _label.textAlignment = NSTextAlignmentCenter;
        _label.lineBreakMode = NSLineBreakByTruncatingTail;
        [_blurView.contentView addSubview:_label];
    }
    return self;
}

+ (instancetype)showInView:(UIView *)hostView text:(NSString *)text duration:(NSTimeInterval)duration {
    if (!hostView) return nil;
    VLRareToastPill *pill = [[self alloc] initWithText:text ?: @""];
    pill.center = CGPointMake(CGRectGetMidX(hostView.bounds), CGRectGetMaxY(hostView.bounds) - 90);
    pill.alpha = 0;
    pill.transform = CGAffineTransformMakeTranslation(0, 12);
    [hostView addSubview:pill];

    [UIView animateWithDuration:0.22 animations:^{
        pill.alpha = 1;
        pill.transform = CGAffineTransformIdentity;
    }];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(MAX(0.5, duration) * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        [pill dismissAnimated:YES];
    });
    return pill;
}

- (void)dismissAnimated:(BOOL)animated {
    void (^remove)(void) = ^{
        [self removeFromSuperview];
    };
    if (animated) {
        [UIView animateWithDuration:0.2 animations:^{
            self.alpha = 0;
            self.transform = CGAffineTransformMakeTranslation(0, -8);
        } completion:^(BOOL f) { remove(); }];
    } else {
        remove();
    }
}

@end
