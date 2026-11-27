#import "VLCyberSheetItem.h"

@implementation VLCyberSheetItem

+ (instancetype)itemWithTitle:(NSString *)title
                       detail:(NSString *)detail
                        badge:(NSString *)badge
                       symbol:(NSString *)symbol
                       accent:(UIColor *)accent
                      handler:(void (^)(VLCyberSheetItem *))handler {
    VLCyberSheetItem *item = [VLCyberSheetItem new];
    item.title = title ?: @"";
    item.detail = detail;
    item.badge = badge;
    item.symbol = symbol;
    item.accent = accent;
    item.handler = handler;
    return item;
}

@end
