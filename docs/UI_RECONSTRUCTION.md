# 4.x UI 逆向记录（VansonHUDPro v4.2.2）

## 结论

`VansonHUDPro_v4.2.2.dylib` 是一个 arm64/arm64e FAT Mach-O，Objective-C 元数据完整保留：

- 80 个类、3763 个选择器、完整属性类型字符串。
- 与 v3.5 源码相比，主面板仍然叫 `VPanel` / `VPanelImpl`，悬浮球仍然叫 `VLFloatingButton`，说明 UI 架构是延续的，不是重写。
- 4.x 新增了一批**视觉组件类**（下面列出）。这些类的接口可以从元数据还原；**方法体是 arm64 机器码**，仅靠本地工具无法逐行还原为原始 Objective-C 源码，需要 IDA / Hopper / Ghidra 之类的反编译器。本分支提供的是「按元数据接口重建的等价实现」，不是逐字还原的原源码。

## 元数据中确认的 4.x 新增视觉类

| 类 | 用途线索（来自属性/选择器） |
|---|---|
| `VLRareTheme` | `accentCyan` / `accentIndigo` / `accentMagenta` / `accentViolet`、`isLightTheme`、`onAccentTextColor`、`reloadIconAndTheme` |
| `VLRareOrbView` | `bloomGrad` / `specularGrad` / `ribbonGrad` / `marqueeConicLayer` 及对应 mask/layer |
| `VLRareEdgeGlowView` | 卡片边缘流光，`assistantEdgeGlow` / `edgeGlow` |
| `VLRareToastPill` | 胶囊提示 |
| `VLCyberSegment` | 替换 `UISegmentedControl`：`memModeSeg` / `memTypeSeg` / `browserTypeSeg` / `nearbyTypeSeg` 等 |
| `VLCyberSheet` / `VLCyberSheetItem` | `cardTitle` / `cardDetail` / `cardBadge` / `cardSymbol` / `cardActions` |
| `VLStudioCard`（本分支命名） | `createStudioCardAtFrame:`、`cardBlur`（`UIVisualEffectView`）、`applyCyberBracketsToView:color:length:` |

其余如 `VLProCloudClient`、`VLProAirPodsPromptSheet`、`VLNetworkInspector`、`VLAIWriteProposal` 等属于 Pro 功能，**未包含在本次重建中**。

## 本分支新增文件

```
src/UI/VLRareTheme.{h,m}
src/UI/VLRareOrbView.{h,m}
src/UI/VLRareEdgeGlowView.{h,m}
src/UI/VLRareToastPill.{h,m}
src/UI/VLCyberSegment.{h,m}
src/UI/VLCyberSheet.{h,m}
src/UI/VLCyberSheetItem.{h,m}
src/UI/VLStudioCard.{h,m}
```

`VLCyberSegment` 的接口刻意对齐 `UISegmentedControl` 常用子集（`initWithItems:`、`selectedSegmentIndex`、`setTitle:forSegmentAtIndex:`、`UIControlEventValueChanged`），方便后续逐页替换现有 `memModeSeg` / `memTypeSeg` 等控件，而不需要一次改完所有内存页逻辑。

## 提取方法

```python
# 解析 FAT Mach-O -> arm64 slice -> LC_SEGMENT_64
# __TEXT,__objc_classname / __objc_methname / __objc_methtype 为连续 C 字符串表
# __DATA_CONST,__objc_classlist 指向 objc_class -> class_ro_t -> method_list_t
```

注意：该二进制使用了 chained fixups，指针带高位 tag，解析时需要掩码后再映射到段内文件偏移。

## 未还原部分

- 所有方法的具体机器码逻辑（配色数值、动画时间曲线、精确 frame 计算）。
- `VLAssistantChatView` / `VLChatBubbleCell` / `VLCrosshairPicker` 等偏 Pro 的交互组件。
- 4.4.2 相对 4.2.2 的变更（本地只有 4.2.2 的 dylib）。
