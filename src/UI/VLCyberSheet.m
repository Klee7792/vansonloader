#import "VLCyberSheet.h"
#import "VLRareTheme.h"
#import "VLRareEdgeGlowView.h"

@interface VLCyberSheet ()
@property (nonatomic, strong) UIView *dimView;
@property (nonatomic, strong) UIView *card;
@property (nonatomic, strong) UIVisualEffectView *cardBlur;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UIStackView *actionsStack;
@property (nonatomic, strong) VLRareEdgeGlowView *edgeGlow;
@end

@implementation VLCyberSheet

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _cardAtBottom = NO;
        self.backgroundColor = [UIColor clearColor];

        _dimView = [[UIView alloc] initWithFrame:self.bounds];
        _dimView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.55];
        [self addSubview:_dimView];
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(onDimTap)];
        [_dimView addGestureRecognizer:tap];

        _card = [[UIView alloc] initWithFrame:CGRectZero];
        _card.backgroundColor = [VLRareTheme sharedTheme].cardBackground;
        _card.layer.cornerRadius = 16;
        _card.layer.borderWidth = 1;
        _card.layer.borderColor = [VLRareTheme sharedTheme].accentCyan.CGColor;
        _card.clipsToBounds = YES;
        [self addSubview:_card];

        _cardBlur = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleDark]];
        [_card insertSubview:_cardBlur atIndex:0];

        _titleLabel = [[UILabel alloc] initWithFrame:CGRectZero];
        _titleLabel.font = [UIFont boldSystemFontOfSize:13];
        _titleLabel.textColor = [VLRareTheme sharedTheme].accentCyan;
        _titleLabel.textAlignment = NSTextAlignmentCenter;
        [_card addSubview:_titleLabel];

        _actionsStack = [[UIStackView alloc] initWithFrame:CGRectZero];
        _actionsStack.axis = UILayoutConstraintAxisVertical;
        _actionsStack.spacing = 6;
        _actionsStack.distribution = UIStackViewDistributionFillEqually;
        [_card addSubview:_actionsStack];

        _edgeGlow = [[VLRareEdgeGlowView alloc] initWithFrame:CGRectZero color:[VLRareTheme sharedTheme].accentCyan];
        [_card addSubview:_edgeGlow];
    }
    return self;
}

- (instancetype)initWithTitle:(NSString *)title items:(NSArray<VLCyberSheetItem *> *)items {
    self = [self initWithFrame:CGRectZero];
    if (self) {
        _titleLabel.text = title;
        self.items = items;
    }
    return self;
}

- (void)setItems:(NSArray<VLCyberSheetItem *> *)items {
    _items = [items copy];
    for (UIView *v in _actionsStack.arrangedSubviews) {
        [_actionsStack removeArrangedSubview:v];
        [v removeFromSuperview];
    }
    for (VLCyberSheetItem *item in _items) {
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        NSString *text = item.badge.length ? [NSString stringWithFormat:@"%@  ·  %@", item.title, item.badge] : item.title;
        [btn setTitle:text forState:UIControlStateNormal];
        btn.titleLabel.font = [UIFont boldSystemFontOfSize:11];
        btn.tag = [_items indexOfObject:item];
        btn.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        btn.titleEdgeInsets = UIEdgeInsetsMake(0, 12, 0, 0);
        btn.backgroundColor = [[UIColor whiteColor] colorWithAlphaComponent:0.04];
        btn.layer.cornerRadius = 8;
        btn.layer.borderWidth = 1;
        btn.layer.borderColor = (item.accent ?: [VLRareTheme sharedTheme].accentCyan).CGColor;
        [btn setTitleColor:item.accent ?: [VLRareTheme sharedTheme].accentCyan forState:UIControlStateNormal];
        [btn addTarget:self action:@selector(onItemTap:) forControlEvents:UIControlEventTouchUpInside];
        [_actionsStack addArrangedSubview:btn];
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    self.dimView.frame = self.bounds;

    CGFloat w = MIN(CGRectGetWidth(self.bounds) - 32, 380);
    CGFloat rowH = 36;
    CGFloat h = 46 + rowH * self.items.count + 16;
    CGFloat x = (CGRectGetWidth(self.bounds) - w) / 2;
    CGFloat y = self.cardAtBottom
        ? CGRectGetHeight(self.bounds) - h - 24
        : (CGRectGetHeight(self.bounds) - h) / 2;
    self.card.frame = CGRectMake(x, y, w, h);
    self.cardBlur.frame = self.card.bounds;
    self.edgeGlow.frame = self.card.bounds;
    [self.card bringSubviewToFront:self.edgeGlow];
    self.titleLabel.frame = CGRectMake(12, 8, w - 24, 28);
    self.actionsStack.frame = CGRectMake(12, 42, w - 24, rowH * self.items.count);
}

- (void)onItemTap:(UIButton *)sender {
    NSUInteger idx = sender.tag;
    if (idx < self.items.count) {
        VLCyberSheetItem *item = self.items[idx];
        if (item.handler) item.handler(item);
    }
    [self dismissAnimated:YES];
}

- (void)onDimTap {
    [self dismissAnimated:YES];
}

- (void)showInView:(UIView *)hostView animated:(BOOL)animated {
    if (!hostView) return;
    self.frame = hostView.bounds;
    self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    [hostView addSubview:self];
    self.alpha = 0;
    [UIView animateWithDuration:animated ? 0.2 : 0 animations:^{ self.alpha = 1; }];
}

- (void)dismissAnimated:(BOOL)animated {
    [self.edgeGlow stopAnimating];
    [UIView animateWithDuration:animated ? 0.18 : 0 animations:^{
        self.alpha = 0;
    } completion:^(BOOL f) {
        [self removeFromSuperview];
        if (self.onDismiss) self.onDismiss();
    }];
}

@end
