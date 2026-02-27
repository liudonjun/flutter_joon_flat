// Copyright (c) 2025 flutter_joon_flat. Interactive extensions: tooltip, inkWell, hero, semantics, material.

import 'package:flutter/material.dart';

/// 交互与辅助链式扩展：tooltip、inkWell、hero、semantics、material。
/// 使用方式：child.tooltip('提示').hero('id')。
extension JoonFlatInteractive on Widget {
  /// 长按/悬停显示提示文案。
  Widget tooltip(String message, {Duration? waitDuration}) => Tooltip(
        message: message,
        waitDuration: waitDuration,
        child: this,
      );

  /// Material 风格的水波纹点击。需在 Material 祖先下使用。
  Widget inkWell({
    VoidCallback? onTap,
    VoidCallback? onDoubleTap,
    VoidCallback? onLongPress,
    VoidCallback? onTapCancel,
    Color? focusColor,
    Color? hoverColor,
    Color? highlightColor,
    Color? splashColor,
    double? borderRadius,
  }) =>
      Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onDoubleTap: onDoubleTap,
          onLongPress: onLongPress,
          onTapCancel: onTapCancel,
          focusColor: focusColor,
          hoverColor: hoverColor,
          highlightColor: highlightColor,
          splashColor: splashColor,
          borderRadius: borderRadius != null
              ? BorderRadius.circular(borderRadius)
              : null,
          child: this,
        ),
      );

  /// Hero 动画占位，用于页面切换共享元素。tag 需与目标页 Hero 的 tag 一致。
  Widget hero(Object tag, {HeroFlightShuttleBuilder? flightShuttleBuilder}) =>
      Hero(
        tag: tag,
        flightShuttleBuilder: flightShuttleBuilder,
        child: this,
      );

  /// 语义标签，用于无障碍与测试。
  Widget semantics({
    String? label,
    String? value,
    String? hint,
    bool? button,
    bool? link,
    bool? header,
    bool? textField,
    bool? focused,
    bool? readOnly,
    bool? enabled,
    bool? checked,
    bool? selected,
    bool? expanded,
    bool? obscured,
    bool? scopesRoute,
    bool? namesRoute,
    bool? liveRegion,
    int? maxValueLength,
    VoidCallback? onTap,
    VoidCallback? onLongPress,
    VoidCallback? onScrollLeft,
    VoidCallback? onScrollRight,
    VoidCallback? onScrollUp,
    VoidCallback? onScrollDown,
    VoidCallback? onIncrease,
    VoidCallback? onDecrease,
    VoidCallback? onCopy,
    VoidCallback? onCut,
    VoidCallback? onPaste,
    VoidCallback? onDismiss,
    bool excludeSemantics = false,
  }) =>
      Semantics(
        label: label,
        value: value,
        hint: hint,
        button: button,
        link: link,
        header: header,
        textField: textField,
        focused: focused,
        readOnly: readOnly,
        enabled: enabled,
        checked: checked,
        selected: selected,
        expanded: expanded,
        obscured: obscured,
        scopesRoute: scopesRoute,
        namesRoute: namesRoute,
        liveRegion: liveRegion,
        maxValueLength: maxValueLength,
        onTap: onTap,
        onLongPress: onLongPress,
        onScrollLeft: onScrollLeft,
        onScrollRight: onScrollRight,
        onScrollUp: onScrollUp,
        onScrollDown: onScrollDown,
        onIncrease: onIncrease,
        onDecrease: onDecrease,
        onCopy: onCopy,
        onCut: onCut,
        onPaste: onPaste,
        onDismiss: onDismiss,
        excludeSemantics: excludeSemantics,
        child: this,
      );

  /// 用 Material 包裹，提供墨水效果等。color 默认透明。
  Widget material({
    Color? color,
    double elevation = 0,
    Color? shadowColor,
    ShapeBorder? shape,
    BorderRadius? borderRadius,
    Clip clipBehavior = Clip.none,
  }) =>
      Material(
        color: color ?? Colors.transparent,
        elevation: elevation,
        shadowColor: shadowColor,
        shape: shape,
        borderRadius: borderRadius,
        clipBehavior: clipBehavior,
        child: this,
      );
}
