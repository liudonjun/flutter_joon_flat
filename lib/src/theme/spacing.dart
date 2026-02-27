// Copyright (c) 2025 flutter_joon_flat. Tailwind-style spacing & radius scale.

/// Tailwind 风格的设计 token：间距与圆角 scale。
/// 间距以 4px 为步进（Tailwind 默认 1 unit = 0.25rem ≈ 4px）。
///
/// 使用示例：
/// ```dart
/// Text('Hi').p(JoonSpacing.p4).roundedLg()  // p4=16
/// ```
class JoonSpacing {
  JoonSpacing._();

  /// 间距 scale（4px 步进，对应 Tailwind 默认）。p* 为 Tailwind 风格别名（p-4 → p4）。
  static const double s0 = 0;
  static const double s1 = 4;
  static const double s2 = 8;
  static const double s3 = 12;
  static const double s4 = 16;
  static const double s5 = 20;
  static const double s6 = 24;
  static const double s8 = 32;
  static const double s10 = 40;
  static const double s12 = 48;
  static const double s16 = 64;

  static const double p0 = s0, p1 = s1, p2 = s2, p3 = s3, p4 = s4, p5 = s5, p6 = s6, p8 = s8, p10 = s10, p12 = s12, p16 = s16;
}

/// 圆角预设（类似 Tailwind rounded-sm / rounded-md / rounded-lg / rounded-xl / rounded-full）
class JoonRadius {
  JoonRadius._();

  static const double none = 0;
  static const double sm = 2;
  static const double md = 6;
  static const double lg = 8;
  static const double xl = 12;
  static const double xxl = 16;
  /// 全圆角（胶囊/圆形）
  static const double full = 9999;
}
