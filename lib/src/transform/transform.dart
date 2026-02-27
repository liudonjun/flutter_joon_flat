// Copyright (c) 2025 flutter_joon_flat. Transform extensions: rotate, scale, translate, flip.

import 'package:flutter/widgets.dart';

/// 变换链式扩展：rotate、scale、translate、flip。
/// 使用方式：child.rotate(0.1).scale(1.2).translate(10, 10)。
extension JoonFlatTransform on Widget {
  /// 绕中心旋转。angle 为弧度，顺时针为正。
  Widget rotate(double angle, {AlignmentGeometry? alignment}) => Transform.rotate(
        angle: angle,
        alignment: alignment ?? Alignment.center,
        child: this,
      );

  /// 缩放。仅传 scale 为统一缩放；若传 scaleX/scaleY 则使用二者（与 Flutter 约定：scale 与 scaleX/scaleY 不可同时使用）。
  Widget scale(double scale, {double? scaleX, double? scaleY, AlignmentGeometry? alignment}) {
    final align = alignment ?? Alignment.center;
    if (scaleX == null && scaleY == null) {
      return Transform.scale(scale: scale, alignment: align, child: this);
    }
    return Transform.scale(
      scaleX: scaleX ?? scale,
      scaleY: scaleY ?? scale,
      alignment: align,
      child: this,
    );
  }

  /// 平移。dx/dy 为逻辑像素偏移。
  Widget translate(double dx, [double? dy]) => Transform.translate(
        offset: Offset(dx, dy ?? 0),
        child: this,
      );

  /// 使用 Offset 平移。
  Widget translateOffset(Offset offset) => Transform.translate(
        offset: offset,
        child: this,
      );

  /// 水平翻转。
  Widget flipX({AlignmentGeometry alignment = Alignment.center}) =>
      Transform(
        alignment: alignment,
        transform: Matrix4.identity()..scale(-1.0, 1.0),
        child: this,
      );

  /// 垂直翻转。
  Widget flipY({AlignmentGeometry alignment = Alignment.center}) =>
      Transform(
        alignment: alignment,
        transform: Matrix4.identity()..scale(1.0, -1.0),
        child: this,
      );

  /// 自定义矩阵变换。
  Widget transform(Matrix4 transform, {AlignmentGeometry? alignment}) => Transform(
        transform: transform,
        alignment: alignment ?? Alignment.center,
        child: this,
      );
}
