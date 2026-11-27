/**
 * VLCyberSheetItem - 4.x 赛博操作面板条目（视觉重建）
 */
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface VLCyberSheetItem : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy, nullable) NSString *detail;
@property (nonatomic, copy, nullable) NSString *badge;
@property (nonatomic, copy, nullable) NSString *symbol;
@property (nonatomic, strong, nullable) UIColor *accent;
@property (nonatomic, copy, nullable) void (^handler)(VLCyberSheetItem *item);

+ (instancetype)itemWithTitle:(NSString *)title
                       detail:(nullable NSString *)detail
                        badge:(nullable NSString *)badge
                       symbol:(nullable NSString *)symbol
                       accent:(nullable UIColor *)accent
                      handler:(nullable void (^)(VLCyberSheetItem *item))handler;

@end

NS_ASSUME_NONNULL_END
