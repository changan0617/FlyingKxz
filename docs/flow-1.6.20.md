# 流畅版 1.6.20

## 底栏高亮胶囊：挤压/拖到两端时不再穿出玻璃边框

用户截图指出：贴到左（或右）端并随速度挤压时，胶囊的一半会伸出玻璃底栏的圆角被裁掉，
像「穿模」。这一版把胶囊从 `Align + Transform.scale`（只按中心缩放、不检查轨道边界）
改成显式的矩形布局 + 圆角裁剪兜底。

### 现在的规则（`NavigatorPillLayout.forPose`）

- 每项一格：`baseWidth = trackWidth / 3`，高度为整个轨道高。
- 挤压（速度拉伸）仍是横向拉长、纵向变薄：`stretch = 1 + (速度 × 拉伸强度)` 封顶 1.32，
  宽度 `baseWidth × stretch`（不超过整个轨道宽），高度 `trackHeight / stretch`，垂直居中。
- 位置 = `(position + 0.5) × baseWidth` 为中心；但最终 `left` 夹在 `[0, trackWidth - width]`：
  - 贴左墙时 `left = 0`，多出来的宽度全部向右（向内）长，**不再出现负的 left**；
  - 贴右墙时 `right = trackWidth`，多出来的宽度全部向左（向内）长；
  - 中间项仍左右对称向外长，中心不漂移；
  - 橡皮筋拖出首/末项、松手回弹过冲、甚至异常大的位置/速度，都只会贴墙，不会画到玻璃外。
- 绘制层 `NavigatorPillLayer` 在 `Positioned` 外面再套一层同半径（24）的
  `ClipRRect + Stack(clipBehavior: Clip.hardEdge)` 做最终保险：即使出现极端参数或
  一帧异常值，视觉上也不会越过胶囊轨道。

胶囊外观（圆角、白 .38 边框 .7、白 .32 → 主题色 .25 渐变）保持不变；仍然只订阅
`navigatorPose` 重建胶囊层，底栏图标和文字不随每帧重建。

## 验证

- `test/navigator_liquid_test.dart` 新增「胶囊挤压不越界（不穿模）」组 8 个用例：
  静止三等分；贴左墙以左墙为锚只向右伸长（旧写法此处 left 会是负值）；贴右墙以右墙
  为锚只向左伸长；中间项对称不漂移；橡皮筋越界/回弹过冲/极大位置速度都在轨道内；
  拉伸滑杆最大值 + 极大速度仍只到 1.32 封顶；0 宽/极窄轨道不产生负宽/NaN；
  `NavigatorPillLayer` 组件级检查 Positioned 的 left/right/height 与 ClipRRect 半径。
- 回归 41 项（navigator_liquid 29 + 其余）与 `flutter analyze` 见发布日志。
