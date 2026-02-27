// Copyright (c) 2025 flutter_joon_flat. Gesture extensions: onTap, onLongPress, onPan, onScale.

import 'package:flutter/widgets.dart';

/// 手势链式扩展：onTap、onLongPress、onPan、onScale 等。
/// 使用方式：child.onTap(() {}).onLongPress(() {})。
extension JoonFlatGesture on Widget {
  /// 点击。等价于 GestureDetector(onTap: onTap, child: this)。
  Widget onTap(VoidCallback? onTap) => GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: this,
      );

  /// 长按。
  Widget onLongPress(VoidCallback? onLongPress) => GestureDetector(
        onLongPress: onLongPress,
        behavior: HitTestBehavior.opaque,
        child: this,
      );

  /// 双击。
  Widget onDoubleTap(VoidCallback? onDoubleTap) => GestureDetector(
        onDoubleTap: onDoubleTap,
        behavior: HitTestBehavior.opaque,
        child: this,
      );

  /// 拖拽（水平/垂直滑动）。onPanUpdate(DragUpdateDetails)、onPanEnd(DragEndDetails) 等。
  Widget onPan({
    GestureDragStartCallback? onPanStart,
    GestureDragUpdateCallback? onPanUpdate,
    GestureDragEndCallback? onPanEnd,
    GestureDragCancelCallback? onPanCancel,
  }) =>
      GestureDetector(
        onPanStart: onPanStart,
        onPanUpdate: onPanUpdate,
        onPanEnd: onPanEnd,
        onPanCancel: onPanCancel,
        behavior: HitTestBehavior.opaque,
        child: this,
      );

  /// 缩放（双指）。onScaleStart/Update/End。
  Widget onScale({
    GestureScaleStartCallback? onScaleStart,
    GestureScaleUpdateCallback? onScaleUpdate,
    GestureScaleEndCallback? onScaleEnd,
  }) =>
      GestureDetector(
        onScaleStart: onScaleStart,
        onScaleUpdate: onScaleUpdate,
        onScaleEnd: onScaleEnd,
        behavior: HitTestBehavior.opaque,
        child: this,
      );

  /// 垂直拖拽（如列表滑动）。
  Widget onVerticalDrag({
    GestureDragStartCallback? onVerticalDragStart,
    GestureDragUpdateCallback? onVerticalDragUpdate,
    GestureDragEndCallback? onVerticalDragEnd,
    GestureDragCancelCallback? onVerticalDragCancel,
  }) =>
      GestureDetector(
        onVerticalDragStart: onVerticalDragStart,
        onVerticalDragUpdate: onVerticalDragUpdate,
        onVerticalDragEnd: onVerticalDragEnd,
        onVerticalDragCancel: onVerticalDragCancel,
        behavior: HitTestBehavior.opaque,
        child: this,
      );

  /// 水平拖拽。
  Widget onHorizontalDrag({
    GestureDragStartCallback? onHorizontalDragStart,
    GestureDragUpdateCallback? onHorizontalDragUpdate,
    GestureDragEndCallback? onHorizontalDragEnd,
    GestureDragCancelCallback? onHorizontalDragCancel,
  }) =>
      GestureDetector(
        onHorizontalDragStart: onHorizontalDragStart,
        onHorizontalDragUpdate: onHorizontalDragUpdate,
        onHorizontalDragEnd: onHorizontalDragEnd,
        onHorizontalDragCancel: onHorizontalDragCancel,
        behavior: HitTestBehavior.opaque,
        child: this,
      );
}
