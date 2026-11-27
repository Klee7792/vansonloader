/**
 * VLCyberSegment - 4.x 赛博分段控件（视觉重建）
 * 接口对齐 UISegmentedControl 的常用子集，便于逐页替换。
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface VLCyberSegment : UIControl

@property (nonatomic, copy, nullable) NSArray<NSString *> *items;
@property (nonatomic, assign) NSInteger selectedSegmentIndex;
@property (nonatomic, readonly) NSUInteger numberOfSegments;
@property (nonatomic, strong, nullable) UIColor *accentColor;

- (instancetype)initWithItems:(nullable NSArray<NSString *> *)items;
- (void)setTitle:(nullable NSString *)title forSegmentAtIndex:(NSUInteger)index;
- (nullable NSString *)titleForSegmentAtIndex:(NSUInteger)index;

@end

NS_ASSUME_NONNULL_END
