// flutter_joon_flat — Flutter Widget 扁平化扩展库，将嵌套的 widget 树转为链式调用。
// 设计参考 Tailwind CSS：p/px/py、m/mx/my、rounded-sm/md/lg、shadow-sm/md/lg、JoonSpacing/JoonRadius。
//
// 使用示例：Text('Hi').p(16).bg(Colors.white).roundedLg().shadowMd().onTap(() {}).center()

library flutter_joon_flat;

export 'src/theme/spacing.dart';
export 'src/layout/layout.dart';
export 'src/decoration/decoration.dart';
export 'src/gesture/gesture.dart';
export 'src/visibility/visibility.dart';
export 'src/transform/transform.dart';
export 'src/interactive/interactive.dart';
export 'src/conditional/conditional.dart';
