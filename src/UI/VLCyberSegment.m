#import "VLCyberSegment.h"
#import "VLRareTheme.h"

@implementation VLCyberSegment {
    NSMutableArray<UIButton *> *_buttons;
}
@synthesize accentColor = _accentColor;

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        _buttons = [NSMutableArray array];
        _selectedSegmentIndex = UISegmentedControlNoSegment;
        self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.24];
        self.layer.cornerRadius = 7;
        self.layer.borderWidth = 1;
        self.layer.borderColor = [VLRareTheme accentViolet].CGColor;
        self.clipsToBounds = YES;
    }
    return self;
}

- (instancetype)initWithItems:(NSArray<NSString *> *)items {
    self = [self initWithFrame:CGRectZero];
    if (self) {
        self.items = items;
    }
    return self;
}

- (void)setAccentColor:(UIColor *)accentColor {
    _accentColor = accentColor;
    self.layer.borderColor = (accentColor ?: [VLRareTheme accentViolet]).CGColor;
    [self updateStyles];
}

- (UIColor *)accentColor {
    return _accentColor ?: [VLRareTheme accentViolet];
}

- (void)setItems:(NSArray<NSString *> *)items {
    _items = [items copy];
    for (UIButton *b in _buttons) [b removeFromSuperview];
    [_buttons removeAllObjects];

    for (NSString *title in _items) {
        UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
        [btn setTitle:title ?: @"" forState:UIControlStateNormal];
        btn.titleLabel.font = [UIFont boldSystemFontOfSize:10];
        btn.tag = _buttons.count;
        [btn addTarget:self action:@selector(onSegmentTap:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:btn];
        [_buttons addObject:btn];
    }
    if (_selectedSegmentIndex >= (NSInteger)_buttons.count) {
        _selectedSegmentIndex = UISegmentedControlNoSegment;
    }
    [self setNeedsLayout];
    [self updateStyles];
}

- (NSUInteger)numberOfSegments {
    return _buttons.count;
}

- (void)setTitle:(NSString *)title forSegmentAtIndex:(NSUInteger)index {
    if (index >= _buttons.count) return;
    [_buttons[index] setTitle:title ?: @"" forState:UIControlStateNormal];
}

- (NSString *)titleForSegmentAtIndex:(NSUInteger)index {
    return index < _buttons.count ? [_buttons[index] titleForState:UIControlStateNormal] : nil;
}

- (void)setSelectedSegmentIndex:(NSInteger)selectedSegmentIndex {
    if (_selectedSegmentIndex == selectedSegmentIndex) return;
    _selectedSegmentIndex = selectedSegmentIndex;
    [self updateStyles];
    [self sendActionsForControlEvents:UIControlEventValueChanged];
}

- (void)onSegmentTap:(UIButton *)sender {
    self.selectedSegmentIndex = sender.tag;
}

- (void)updateStyles {
    UIColor *accent = self.accentColor;
    for (UIButton *btn in _buttons) {
        BOOL active = (btn.tag == _selectedSegmentIndex);
        btn.backgroundColor = active ? [accent colorWithAlphaComponent:0.85] : [[VLRareTheme inputBackgroundColor] colorWithAlphaComponent:0.55];
        [btn setTitleColor:active ? [VLRareTheme onAccentTextColor] : [VLRareTheme textSecondary]
                   forState:UIControlStateNormal];
        btn.layer.borderWidth = active ? 1 : 0;
        btn.layer.borderColor = [accent colorWithAlphaComponent:0.4].CGColor;
    }
}

- (void)layoutSubviews {
    [super layoutSubviews];
    NSUInteger count = _buttons.count;
    if (count == 0) return;
    CGFloat gap = 2;
    CGFloat w = (CGRectGetWidth(self.bounds) - gap * (count - 1)) / count;
    CGFloat h = CGRectGetHeight(self.bounds);
    for (NSUInteger i = 0; i < count; i++) {
        UIButton *btn = _buttons[i];
        btn.frame = CGRectMake(i * (w + gap), 1, w, h - 2);
        btn.layer.cornerRadius = 5;
    }
}

@end
