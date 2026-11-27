/**
 * VLStudioCard - 4.x 玻璃卡片与赛博括号（视觉重建）
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface VLStudioCard : NSObject

/// 带毛玻璃、描边和柔光的卡片容器
+ (UIView *)createStudioCardAtFrame:(CGRect)frame;

/// 在视图四角绘制 L 形赛博括号
+ (void)applyCyberBracketsToView:(UIView *)view color:(nullable UIColor *)color length:(CGFloat)length;

@end

NS_ASSUME_NONNULL_END
