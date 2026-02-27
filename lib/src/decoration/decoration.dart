// Copyright (c) 2025 flutter_joon_flat. Decoration extensions: bg, rounded, shadow, clip, card（纯 Container，无 Material）。

import 'package:flutter/widgets.dart';

import '../theme/spacing.dart';

/// 装饰链式扩展：背景色、圆角、阴影、裁剪、card（无 Material 依赖）。
/// 使用方式：child.bg(color).roundedLg().shadowMd()。
extension JoonFlatDecoration on Widget {
  /// 纯色背景（Tailwind bg-*）。
  Widget bg(Color color) => DecoratedBox(
        decoration: BoxDecoration(color: color),
        child: this,
      );

  /// 圆角。可传 double、BorderRadius 或 JoonRadius 预设。
  Widget rounded(dynamic radius) {
    final BorderRadius r = radius is BorderRadius
        ? radius
        : BorderRadius.circular(radius is double ? radius : 8.0);
    return ClipRRect(borderRadius: r, child: this);
  }

  /// 圆角预设（Tailwind 风格）：roundedSm / roundedMd / roundedLg / roundedXl / roundedFull。
  Widget roundedSm() => rounded(JoonRadius.sm);
  Widget roundedMd() => rounded(JoonRadius.md);
  Widget roundedLg() => rounded(JoonRadius.lg);
  Widget roundedXl() => rounded(JoonRadius.xl);
  Widget roundedFull() => rounded(JoonRadius.full);

  /// 圆角矩形裁剪 + 可选背景。若只做裁剪不设背景，用 [rounded]。
  Widget roundedBox(
    dynamic radius, {
    Color? color,
    Border? border,
    List<BoxShadow>? boxShadow,
  }) {
    final BorderRadius r = radius is BorderRadius
        ? radius
        : BorderRadius.circular(radius is double ? radius : 8.0);
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: r,
        border: border,
        boxShadow: boxShadow,
      ),
      child: ClipRRect(borderRadius: r, child: this),
    );
  }

  /// 盒阴影。不改变布局，仅绘制阴影。
  Widget shadow({
    Color color = const Color(0x1A000000),
    Offset offset = Offset.zero,
    double blurRadius = 10,
    double spreadRadius = 0,
  }) =>
      DecoratedBox(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: color,
              offset: offset,
              blurRadius: blurRadius,
              spreadRadius: spreadRadius,
            ),
          ],
        ),
        child: this,
      );

  /// 阴影预设（Tailwind 风格）：shadowSm / shadowMd / shadowLg。
  Widget shadowSm() => shadow(blurRadius: 4, offset: const Offset(0, 1));
  Widget shadowMd() => shadow(blurRadius: 10, offset: const Offset(0, 2));
  Widget shadowLg() => shadow(blurRadius: 20, offset: const Offset(0, 4));

  /// 边框。border 为 Border.all(...) 或 Border(...)。
  Widget border(Border border) => DecoratedBox(
        decoration: BoxDecoration(border: border),
        child: this,
      );

  /// 圆形裁剪（常用于头像）。
  Widget clipCircle() => ClipOval(child: this);

  /// 矩形裁剪。
  Widget clipRect({BorderRadius? borderRadius, CustomClipper<RRect>? clipper}) {
    if (clipper != null) {
      return ClipRRect(clipper: clipper, child: this);
    }
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: this,
    );
  }

  /// 使用 Clip 枚举：none, hardEdge, antiAlias, antiAliasWithSaveLayer。
  Widget clipBehavior(Clip clip) => ClipRect(
        clipBehavior: clip,
        child: this,
      );

  /// 组合装饰：背景色 + 圆角 + 可选边框与阴影。返回 Container。
  Widget decorate({
    Color? color,
    BorderRadius? borderRadius,
    Border? border,
    List<BoxShadow>? boxShadow,
    DecorationImage? image,
    Gradient? gradient,
  }) =>
      Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
          border: border,
          boxShadow: boxShadow,
          image: image,
          gradient: gradient,
        ),
        child: this,
      );

  /// 卡片风格：圆角 + 阴影 + 背景色（纯 Container，无 Material）。
  Widget card({
    Color? color,
    double? shapeRadius,
    EdgeInsetsGeometry? margin,
    EdgeInsetsGeometry? padding,
    List<BoxShadow>? boxShadow,
  }) {
    final double r = shapeRadius ?? 4;
    final BorderRadius radius = BorderRadius.circular(r);
    final Widget content =
        padding != null ? Padding(padding: padding, child: this) : this;
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color ?? const Color(0xFFFAFAFA),
        borderRadius: radius,
        boxShadow: boxShadow ??
            const [
              BoxShadow(
                color: Color(0x1A000000),
                offset: Offset(0, 1),
                blurRadius: 2,
              ),
            ],
      ),
      child: ClipRRect(borderRadius: radius, child: content),
    );
  }
}
