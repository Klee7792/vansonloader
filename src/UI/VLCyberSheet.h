/**
 * VLCyberSheet - 4.x 赛博操作面板（视觉重建）
 */
#import <UIKit/UIKit.h>
#import "VLCyberSheetItem.h"

NS_ASSUME_NONNULL_BEGIN

@interface VLCyberSheet : UIView

@property (nonatomic, copy, nullable) NSArray<VLCyberSheetItem *> *items;
@property (nonatomic, assign) BOOL cardAtBottom;
@property (nonatomic, copy, nullable) void (^onDismiss)(void);

- (instancetype)initWithTitle:(nullable NSString *)title items:(nullable NSArray<VLCyberSheetItem *> *)items;
- (void)showInView:(UIView *)hostView animated:(BOOL)animated;
- (void)dismissAnimated:(BOOL)animated;

@end

NS_ASSUME_NONNULL_END
