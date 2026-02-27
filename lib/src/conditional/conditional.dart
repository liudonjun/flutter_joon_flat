// Copyright (c) 2025 flutter_joon_flat. Conditional chain: when, branch, apply.

import 'package:flutter/widgets.dart';

/// 条件链式扩展：when、branch、apply，用于在链式中做条件分支或条件应用。
/// 使用方式：child.when(condition, (w) => w.p(8)).branch(true, (w) => w.bg(red), (w) => w.bg(blue))。
extension JoonFlatConditional on Widget {
  /// 当 [condition] 为 true 时对当前 widget 应用 [builder]，否则返回 this。
  /// 例：Text('Hi').when(isActive, (w) => w.bg(Colors.green))。
  Widget when(bool condition, Widget Function(Widget w) builder) =>
      condition ? builder(this) : this;

  /// 二选一分支：condition 为 true 用 [ifTrue]，否则用 [ifFalse]。
  /// 例：child.branch(hasError, (w) => w.bg(Colors.red), (w) => w.bg(Colors.blue))。
  Widget branch(
    bool condition,
    Widget Function(Widget w) ifTrue,
    Widget Function(Widget w) ifFalse,
  ) =>
      condition ? ifTrue(this) : ifFalse(this);

  /// 对当前 widget 应用 [builder]，并返回 builder 的结果。用于链式中插入多步或条件逻辑。
  /// 例：Text('Hi').apply((w) => condition ? w.p(8) : w.p(4))。
  Widget apply(Widget Function(Widget w) builder) => builder(this);

  /// 当 [condition] 为 true 时替换为 [replacement]，否则保持 this。
  Widget replaceWhen(bool condition, Widget replacement) =>
      condition ? replacement : this;

  /// 当 [condition] 为 true 时保持 this，否则替换为 [replacement]。
  Widget replaceWhenFalse(bool condition, Widget replacement) =>
      condition ? this : replacement;
}
