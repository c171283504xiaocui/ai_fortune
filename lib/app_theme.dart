import 'package:flutter/material.dart';

/// ═══════════════════════════════════════════════
/// AI解签 设计系统 - 色彩体系
/// 风格: 神秘科技 · 深邃星空 · 东方美学
/// ═══════════════════════════════════════════════

class AppColors {
  AppColors._();

  // ── 主色调 ──────────────────────────────────
  static const Color primary = Color(0xFF6C5CE7);        // 神秘紫
  static const Color primaryLight = Color(0xFF8B7EF0);
  static const Color primaryDark = Color(0xFF4A3DB8);

  // ── 金色系 ──────────────────────────────────
  static const Color gold = Color(0xFFFFD700);           // 金色
  static const Color goldLight = Color(0xFFFFE44D);
  static const Color goldDark = Color(0xFFD4A800);
  static const Color goldMuted = Color(0xFFB8964E);

  // ── 背景色 ──────────────────────────────────
  static const Color bgDarkStart = Color(0xFF0D0D1A);    // 深邃星空
  static const Color bgDarkEnd = Color(0xFF16213E);      // 星空渐变
  static const Color bgCard = Color(0xFF1E1E38);         // 卡片背景
  static const Color bgCardLight = Color(0xFF2A2A4A);    // 卡片浅色
  static const Color bgInput = Color(0xFF252545);        // 输入框背景
  static const Color bgOverlay = Color(0x80000000);      // 半透明遮罩

  // ── 文字色 ──────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB8B8D1);
  static const Color textTertiary = Color(0xFF7B7B9E);
  static const Color textGold = Color(0xFFFFD700);

  // ── 语义色 ──────────────────────────────────
  static const Color success = Color(0xFF2ED573);
  static const Color warning = Color(0xFFFFA502);
  static const Color error = Color(0xFFFF4757);
  static const Color info = Color(0xFF3498DB);

  // ── 运势色 ──────────────────────────────────
  static const Color fortuneExcellent = Color(0xFFFFD700);  // 上上签
  static const Color fortuneGood = Color(0xFF2ED573);       // 上签
  static const Color fortuneNeutral = Color(0xFF3498DB);    // 中签
  static const Color fortuneBad = Color(0xFFFFA502);        // 下签
  static const Color fortuneTerrible = Color(0xFFFF4757);   // 下下签

  // ── 渐变色 ──────────────────────────────────
  static const LinearGradient bgGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [bgDarkStart, bgDarkEnd],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C5CE7), Color(0xFF4834D4)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFFD700), Color(0xFFD4A800)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E1E38), Color(0xFF252545)],
  );

  static const LinearGradient aiBubbleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C5CE7), Color(0xFF4834D4)],
  );

  // ── 星空粒子色 ──────────────────────────────
  static const List<Color> starColors = [
    Color(0xFFFFFFFF),
    Color(0xFFE8D5F5),
    Color(0xFFB8B8D1),
    Color(0xFFFFD700),
  ];
}

/// ═══════════════════════════════════════════════
/// 间距系统
/// ═══════════════════════════════════════════════
class AppSpacing {
  AppSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double base = 16.0;
  static const double lg = 20.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 48.0;
}

/// ═══════════════════════════════════════════════
/// 圆角系统
/// ═══════════════════════════════════════════════
class AppRadius {
  AppRadius._();

  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 24.0;
  static const double pill = 999.0;
}

/// ═══════════════════════════════════════════════
/// 阴影系统
/// ═══════════════════════════════════════════════
class AppShadows {
  AppShadows._();

  static List<BoxShadow> card = [
    BoxShadow(
      color: Colors.black.withOpacity(0.3),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> glow(Color color) => [
    BoxShadow(
      color: color.withOpacity(0.4),
      blurRadius: 24,
      spreadRadius: 2,
    ),
  ];

  static List<BoxShadow> goldGlow = [
    BoxShadow(
      color: AppColors.gold.withOpacity(0.3),
      blurRadius: 20,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> purpleGlow = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.4),
      blurRadius: 24,
      spreadRadius: 2,
    ),
  ];
}

/// ═══════════════════════════════════════════════
/// 文字样式
/// ═══════════════════════════════════════════════
class AppTextStyles {
  AppTextStyles._();

  // 超大标题 - 用于评分展示
  static const TextStyle displayLarge = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w700,
    color: AppColors.textGold,
    letterSpacing: 2,
    height: 1.2,
  );

  // 大标题
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: 0.5,
    height: 1.3,
  );

  // 标题
  static const TextStyle headlineMedium = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  );

  // 小标题
  static const TextStyle headlineSmall = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  // 正文
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.6,
  );

  // 辅助文字
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.5,
  );

  // 小字
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textTertiary,
    height: 1.4,
  );

  // 按钮文字
  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    letterSpacing: 1,
  );

  // 标签
  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
}

/// ═══════════════════════════════════════════════
/// 动画时长
/// ═══════════════════════════════════════════════
class AppDurations {
  AppDurations._();

  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 600);
  static const Duration verySlow = Duration(milliseconds: 1000);
  static const Duration pageTransition = Duration(milliseconds: 400);
}
