// Copyright (c) 2025 flutter_joon_flat. Visibility extensions: opacity, visible, offstage, showIf.

import 'package:flutter/widgets.dart';

/// 可见性链式扩展：opacity、visible、offstage、showIf。
/// 使用方式：child.opacity(0.5).showIf(condition)。
extension JoonFlatVisibility on Widget {
  /// 透明度。opacity 取值 0.0～1.0。
  Widget opacity(double opacity) => Opacity(opacity: opacity.clamp(0.0, 1.0), child: this);

  /// 是否可见。false 时占位但不可见（类似 visibility: hidden）。
  Widget visible(bool visible) => Visibility(
        visible: visible,
        maintainAnimation: true,
        maintainState: true,
        maintainSize: true,
        maintainInteractivity: false,
        child: this,
      );

  /// 是否参与布局。false 时不占位、不绘制（类似 visibility: collapsed 或 display: none）。
  Widget offstage(bool offstage) => Offstage(offstage: offstage, child: this);

  /// 根据条件显示：为 true 显示此 widget，为 false 时用 [replacement] 占位（默认 SizedBox.shrink()）。
  Widget showIf(bool condition, {Widget? replacement}) => condition
      ? this
      : (replacement ?? const SizedBox.shrink());

  /// 根据条件隐藏：为 true 时用 [replacement] 占位，为 false 显示此 widget。
  Widget hideIf(bool condition, {Widget? replacement}) => condition
      ? (replacement ?? const SizedBox.shrink())
      : this;

  /// 保持布局的隐藏：不显示但占位。
  Widget invisible() => visible(false);

  /// 不占位的隐藏：不显示且不占位。
  Widget gone() => offstage(true);
}
