import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_theme.dart';
import '../../../shared/widgets/common_widgets.dart';
import '../widgets/fortune_score_ring.dart';
import '../widgets/fortune_dimension_card.dart';
import '../widgets/daily_sign_card.dart';
import '../widgets/quick_entry_grid.dart';
import '../widgets/audio_player_bar.dart';
import '../widgets/weekly_trend_card.dart';
import '../widgets/daily_tips_card.dart';

class FortunePage extends ConsumerStatefulWidget {
  const FortunePage({super.key});

  @override
  ConsumerState<FortunePage> createState() => _FortunePageState();
}

class _FortunePageState extends ConsumerState<FortunePage>
    with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  double _scrollOffset = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()
      ..addListener(() {
        setState(() => _scrollOffset = _scrollController.offset);
      });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return StarryBackground(
      child: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── 顶部 AppBar ─────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(
                top: topPadding + 12,
                left: 20,
                right: 20,
                bottom: 8,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Logo
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'AI解签',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  // 用户头像
                  GestureDetector(
                    onTap: () => context.go('/profile'),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.5),
                          width: 1.5,
                        ),
                        gradient: AppColors.cardGradient,
                      ),
                      child: const Icon(
                        Icons.person_outline_rounded,
                        color: AppColors.textSecondary,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── 今日运势评分圆环 ────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: FortuneScoreRing(score: 78),
            ),
          ),

          // ── 四维运势 ──────────────────
          const SliverToBoxAdapter(
            child: FortuneDimensionCard(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // ── 本周趋势 (付费) ────────────
          const SliverToBoxAdapter(
            child: WeeklyTrendCard(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // ── 今日锦囊 (付费) ────────────
          const SliverToBoxAdapter(
            child: DailyTipsCard(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          // ── AI语音播报 ────────────────
          const SliverToBoxAdapter(
            child: AudioPlayerBar(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),

          // ── 每日一签 & 快速入口 ────────
          const SliverToBoxAdapter(
            child: DailySignCard(),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 16)),

          const SliverToBoxAdapter(
            child: QuickEntryGrid(),
          ),

          // 底部留白 (给 BottomNav)
          const SliverToBoxAdapter(
            child: SizedBox(height: 120),
          ),
        ],
      ),
    );
  }
}
