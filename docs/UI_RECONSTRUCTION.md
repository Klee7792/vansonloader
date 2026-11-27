# 4.x UI 逆向记录（VansonHUDPro v4.2.2）

## 结论

`VansonHUDPro_v4.2.2.dylib` 是 arm64/arm64e FAT Mach-O，Objective-C 元数据完整保留。**不是只能靠截图**：配色、字号、文案、类/方法/属性/ivar、内嵌图片资源都能从二进制里直接读到。

已解析结果：

- 80 个类；`VPanelImpl` 有 **521 个实例方法、112 个属性、108 个 ivar**。
- 主面板仍然是 `VPanel` / `VPanelImpl`，悬浮球仍然是 `VLFloatingButton`，4.x 是延续 v3.5 架构，不是重写。
- `VLRareTheme` 的类方法完整保留：`obsidianPanelColor`、`obsidianSurfaceColor`、`obsidianElevatedColor`、`inputBackgroundColor`、`chromeBarColor`、`accentIndigo/Cyan/Magenta/Violet`、`hairlineStroke`、`specularTopEdge`、`successColor`、`warningColor`、`dangerColor`、`textPrimary/Secondary/Tertiary`、`onAccentTextColor`、`uiFontOfSize:weight:`、`monoFontOfSize:weight:` 等。
- `__cstring` 中有 1252 条中文字符串，包含全部界面文案。
- 发现 6 张内嵌 base64 JPEG（VMinions 头像素材），属于 Pro 侧资源，**未使用**。

## 已直接读取的精确色值

从方法体的 arm64 指令读取常量池 double（不是目测截图）：

| 名称 | 暗色 RGBA | 亮色 RGBA |
|---|---|---|
| `accentViolet` | 0.655, 0.545, 0.980, 1.0 | 0.486, 0.227, 0.929, 1.0 |
| `accentIndigo` | 0.471, 0.475, 1.000, 1.0 | 0.329, 0.322, 0.965, 1.0 |
| `accentCyan` | 0.176, 0.831, 0.749, 1.0 | 0.031, 0.569, 0.698, 1.0 |
| `accentMagenta` | 0.957, 0.447, 0.714, 1.0 | 0.859, 0.153, 0.467, 1.0 |
| `obsidianPanelColor` | 0.039, 0.047, 0.067, panelOpacity | 0.953, 0.961, 0.976, panelOpacity |
| `obsidianSurfaceColor` | 0.075, 0.086, 0.122, 0.92 | 1.000, 1.000, 1.000, 0.94 |
| `inputBackgroundColor` | 0.055, 0.067, 0.098, 0.96 | 0.945, 0.957, 0.980, 1.0 |
| `chromeBarColor` | 0.051, 0.063, 0.090, 0.94 | 0.973, 0.980, 0.992, 0.95 |
| `textPrimary` | 0.953, 0.961, 0.980, 1.0 | 0.067, 0.094, 0.153, 1.0 |
| `textSecondary` | 0.612, 0.647, 0.722, 1.0 | 0.392, 0.455, 0.545, 1.0 |
| `hairlineStroke` | 0.060, 0.090, 0.160, 0.18 | 1.000, 1.000, 1.000, 0.10 |

这些值已写入 `src/UI/VLRareTheme.{h,m}`，并接到 `VLPanel+Internal.h` 的全局色板函数上。

## 已从二进制确认的 UI 结构线索

- 顶栏：`navBar` + `sideRail` + `navTabIndicator` + `navTabButtons` + `sizeButtons` + `navAssistantOrb`。
- 主体：`panelBody` / `pageMemory` / `pageToolbox` / `pageTools` / `pageAbout`。
- 底栏：`footerBar` / `footerUpdateBtn`。
- 内存页：`memModeSeg` / `memTypeSeg` / `memAutoBtn` / `memFuzzyRow` / `memValueField` / `memResultsTable` / `memPageLabel` 等，均使用 `VLCyberSegment` 而不是原生 `UISegmentedControl`。
- 竖屏：`isPortraitLayout` / `portraitBaseScale` 属性确实存在，官方也做了竖屏布局。
- 4.x 顶栏文案来自 dylib：`VansonHUD Pro`、`v4.2.2`、`VMinions`、`已是最新 · 检查更新`。

## 仍需人工反编译的部分

- 每个方法的完整控制流与精确 frame 计算（需要 Ghidra / IDA / Hopper 做 arm64 反编译）。
- `VLProCloudClient`、`VLAIWriteProposal`、`VLChatBubbleCell` 等 Pro / 助手功能，按约定不碰。
- 4.4.2 相对 4.2.2 的变更（本地只有 4.2.2 的 dylib）。

## 当前分支落地状态

- `VLRareTheme` 已改为与二进制一致的类方法接口，色值来自常量池。
- `VLPanelNav` 顶栏改为两行（顶栏 + Tab 行），标题/版本徽章/Tab 文案对齐 4.2.2。
- `VLPanel.m` 增加底部状态栏。
- `VLCyberSegment` 默认主色改为官方紫色。
- 其余页面控件仍沿用 v3.5 实现，属于「风格对齐」而非逐控件 1:1 复刻。
