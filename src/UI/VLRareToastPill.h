/**
 * VLRareToastPill - 4.x 胶囊提示（视觉重建）
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface VLRareToastPill : UIView

@property (nonatomic, strong, readonly) UILabel *label;
@property (nonatomic, strong, readonly) UIVisualEffectView *blurView;

/// 在指定视图上方显示一条胶囊提示，duration 秒后自动淡出
+ (instancetype)showInView:(UIView *)hostView text:(NSString *)text duration:(NSTimeInterval)duration;

- (void)dismissAnimated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
