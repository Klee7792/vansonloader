#ifndef VLLayout_h
#define VLLayout_h

#import <UIKit/UIKit.h>

static inline BOOL VLUsesDuoLayout(CGRect bounds) {
    CGFloat width = CGRectGetWidth(bounds);
    CGFloat height = CGRectGetHeight(bounds);
    CGFloat longEdge = MAX(width, height);
    CGFloat shortEdge = MIN(width, height);
    BOOL nativeDuo = longEdge >= 650.0 && longEdge <= 720.0 &&
                     shortEdge >= 430.0 && shortEdge <= 500.0;
    BOOL scaledDuo = longEdge >= 900.0 && longEdge <= 1000.0 &&
                     shortEdge >= 630.0 && shortEdge <= 700.0;
    return nativeDuo || scaledDuo;
}

static inline CGFloat VLDuoRailWidth(CGRect bounds) {
    return MAX(CGRectGetWidth(bounds), CGRectGetHeight(bounds)) >= 900.0 ? 106.0 : 76.0;
}

static inline UIEdgeInsets VLSafeAreaInsetsForView(UIView *view) {
    if (!view) return UIEdgeInsetsZero;

    UIEdgeInsets insets = UIEdgeInsetsZero;
    if (@available(iOS 11.0, *)) {
        insets = view.safeAreaInsets;
        UIWindow *window = [view isKindOfClass:UIWindow.class] ? (UIWindow *)view : view.window;
        if (window) {
            UIEdgeInsets windowInsets = window.safeAreaInsets;
            insets.top = MAX(insets.top, windowInsets.top);
            insets.left = MAX(insets.left, windowInsets.left);
            insets.bottom = MAX(insets.bottom, windowInsets.bottom);
            insets.right = MAX(insets.right, windowInsets.right);

            if (@available(iOS 13.0, *)) {
                for (UIWindow *candidate in window.windowScene.windows) {
                    if (candidate.hidden || candidate.alpha <= 0.01) continue;
                    UIEdgeInsets candidateInsets = candidate.safeAreaInsets;
                    insets.top = MAX(insets.top, candidateInsets.top);
                    insets.left = MAX(insets.left, candidateInsets.left);
                    insets.bottom = MAX(insets.bottom, candidateInsets.bottom);
                    insets.right = MAX(insets.right, candidateInsets.right);
                }
            }
        }
    }
    return insets;
}

static inline CGRect VLSafeBoundsForView(UIView *view) {
    if (!view) return CGRectZero;
    UIEdgeInsets insets = VLSafeAreaInsetsForView(view);
    if (VLUsesDuoLayout(view.bounds)) {
        CGFloat railWidth = VLDuoRailWidth(view.bounds);
        if (CGRectGetWidth(view.bounds) > CGRectGetHeight(view.bounds)) {
            insets.right = MAX(insets.right, railWidth);
        } else {
            insets.top = MAX(insets.top, railWidth);
        }
    }
    CGRect safeBounds = UIEdgeInsetsInsetRect(view.bounds, insets);
    if (CGRectIsEmpty(safeBounds)) return view.bounds;
    return safeBounds;
}

static inline CGPoint VLCenterOfRect(CGRect rect) {
    return CGPointMake(CGRectGetMidX(rect), CGRectGetMidY(rect));
}

/// 竖屏（含折叠机内屏）判定：窄边为宽、长边为高
static inline BOOL VLIsPortraitLayoutForBounds(CGRect bounds) {
    return CGRectGetWidth(bounds) < CGRectGetHeight(bounds);
}

/// 面板在给定安全区中的目标尺寸。
/// 竖屏：接近满宽的卡片，内容按上下布局，不做整体缩放；
/// 横屏：保持原有最长边 94% / 最大 560 的横屏卡片。
static inline CGSize VLPanelPreferredSizeForSafeFrame(CGRect safeFrame) {
    CGFloat safeW = CGRectGetWidth(safeFrame);
    CGFloat safeH = CGRectGetHeight(safeFrame);
    if (VLIsPortraitLayoutForBounds(safeFrame)) {
        return CGSizeMake(MAX(240.0, safeW - 12.0), MAX(320.0, safeH - 12.0));
    }
    CGFloat longSide = MAX(safeW, safeH);
    CGFloat shortSide = MIN(safeW, safeH);
    return CGSizeMake(MIN(longSide * 0.94, 560.0), shortSide * 0.85);
}

static inline void VLLockVerticalScrollView(UIScrollView *scrollView) {
    if (!scrollView) return;
    scrollView.showsHorizontalScrollIndicator = NO;
    scrollView.alwaysBounceHorizontal = NO;
    scrollView.directionalLockEnabled = YES;
}

#endif /* VLLayout_h */
