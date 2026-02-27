// Copyright (c) 2025 flutter_joon_flat. Layout extensions: padding, align, center, size, expanded, safeArea.

import 'package:flutter/widgets.dart';

/// 布局链式扩展：padding、margin、align、center、size、expanded、safeArea 等。
/// 命名参考 Tailwind：p/px/py/pt/pr/pb/pl = padding，m/mx/my/mt/mr/mb/ml = margin。
/// 使用方式：child.p(16).center() 或 child.p(JoonSpacing.p4).m(8)。
extension JoonFlatLayout on Widget {
  /// 四周统一内边距（p-4）。
  Widget p(double value) => Padding(
        padding: EdgeInsets.all(value),
        child: this,
      );

  /// 水平内边距（px）。
  Widget px(double value) => Padding(
        padding: EdgeInsets.symmetric(horizontal: value),
        child: this,
      );

  /// 垂直内边距（py）。
  Widget py(double value) => Padding(
        padding: EdgeInsets.symmetric(vertical: value),
        child: this,
      );

  /// 上/右/下/左内边距（pt, pr, pb, pl）。
  Widget pt(double value) => Padding(padding: EdgeInsets.only(top: value), child: this);
  Widget pr(double value) => Padding(padding: EdgeInsets.only(right: value), child: this);
  Widget pb(double value) => Padding(padding: EdgeInsets.only(bottom: value), child: this);
  Widget pl(double value) => Padding(padding: EdgeInsets.only(left: value), child: this);

  /// 自定义内边距（任意 EdgeInsets）。
  Widget padding(EdgeInsets padding) => Padding(padding: padding, child: this);

  /// 四周统一外边距（Tailwind m-4）。用 Container(margin) 实现。
  Widget m(double value) => Container(margin: EdgeInsets.all(value), child: this);

  /// 水平外边距（mx）。
  Widget mx(double value) => Container(
        margin: EdgeInsets.symmetric(horizontal: value),
        child: this,
      );

  /// 垂直外边距（my）。
  Widget my(double value) => Container(
        margin: EdgeInsets.symmetric(vertical: value),
        child: this,
      );

  /// 上/右/下/左外边距（mt, mr, mb, ml）。
  Widget mt(double value) => Container(margin: EdgeInsets.only(top: value), child: this);
  Widget mr(double value) => Container(margin: EdgeInsets.only(right: value), child: this);
  Widget mb(double value) => Container(margin: EdgeInsets.only(bottom: value), child: this);
  Widget ml(double value) => Container(margin: EdgeInsets.only(left: value), child: this);

  /// 使用 Align 对齐。alignment 默认 Alignment.center。
  Widget align([AlignmentGeometry alignment = Alignment.center]) =>
      Align(alignment: alignment, child: this);

  /// 居中。等价于 Center(child: this)。
  Widget center() => Center(child: this);

  /// 固定宽高。width/height 为 null 表示不约束该维度。
  Widget size({double? width, double? height}) => SizedBox(
        width: width,
        height: height,
        child: this,
      );

  /// 固定宽度，高度随子组件。
  Widget width(double value) => SizedBox(width: value, child: this);

  /// 固定高度，宽度随子组件。
  Widget height(double value) => SizedBox(height: value, child: this);

  /// 扩展以填充 Flex 剩余空间。仅用于 Row/Column/Flex 的直接子组件。
  Widget expanded([int flex = 1]) => Expanded(flex: flex, child: this);

  /// 弹性占位。仅用于 Row/Column/Flex 的直接子组件。
  Widget flexible([int flex = 1, FlexFit fit = FlexFit.loose]) =>
      Flexible(flex: flex, fit: fit, child: this);

  /// 安全区域包裹，避免刘海/刘海条遮挡。
  Widget safeArea({
    bool left = true,
    bool top = true,
    bool right = true,
    bool bottom = true,
    EdgeInsets minimum = EdgeInsets.zero,
  }) =>
      SafeArea(
        left: left,
        top: top,
        right: right,
        bottom: bottom,
        minimum: minimum,
        child: this,
      );

  /// 限制最大宽高，子组件超出则裁剪。
  Widget constrained({
    double? maxWidth,
    double? maxHeight,
    double? minWidth,
    double? minHeight,
  }) =>
      ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? double.infinity,
          maxHeight: maxHeight ?? double.infinity,
          minWidth: minWidth ?? 0,
          minHeight: minHeight ?? 0,
        ),
        child: this,
      );

  /// 使用 AspectRatio 固定宽高比。
  Widget aspectRatio(double ratio) => AspectRatio(
        aspectRatio: ratio,
        child: this,
      );
}

/// 数字扩展：直接得到 SizedBox 占位，用于 Row/Column 间距。
/// 例：10.ww → SizedBox(width: 10)，10.hw → SizedBox(height: 10)。
extension JoonFlatSizedBoxOnNum on num {
  /// 仅宽度的 SizedBox（如 Row 里 8.ww 当间距）。
  Widget get ww => SizedBox(width: toDouble());

  /// 仅高度的 SizedBox（如 Column 里 8.hw 当间距）。
  Widget get hw => SizedBox(height: toDouble());

  /// 宽高均为该值的 SizedBox（如 16.box 为 16×16 占位）。
  Widget get box => SizedBox(width: toDouble(), height: toDouble());
}
