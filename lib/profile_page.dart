import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_theme.dart';
import '../../../shared/widgets/common_widgets.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return StarryBackground(
      starCount: 20,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            SizedBox(height: topPadding + 20),

            // ── 用户头像区 ──────────────
            _UserHeader(),

            const SizedBox(height: 20),

            // ── 会员状态卡片 ────────────
            _MembershipCard(),

            const SizedBox(height: 16),

            // ── 签到卡片 ────────────────
            _CheckinCard(),

            const SizedBox(height: 16),

            // ── 功能列表 ────────────────
            _MenuSection(
              title: '我的服务',
              items: [
                _MenuItem(Icons.history_rounded, '占卜记录', '查看历史占卜',
                    onTap: () => context.push('/history')),
                _MenuItem(Icons.card_membership_rounded, '会员中心', '管理会员权益',
                    badge: 'VIP',
                    onTap: () => context.push('/membership')),
                _MenuItem(Icons.people_outline_rounded, '邀请好友', '邀请得会员天数'),
              ],
            ),

            const SizedBox(height: 12),

            _MenuSection(
              title: '设置',
              items: [
                _MenuItem(Icons.notifications_outlined, '消息通知', ''),
                _MenuItem(Icons.shield_outlined, '隐私设置', ''),
                _MenuItem(Icons.info_outline_rounded, '关于我们', 'V1.0.0'),
              ],
            ),

            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }
}

class _UserHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 头像
        Container(
          width: 72, height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: AppColors.primaryGradient,
            boxShadow: AppShadows.purpleGlow,
          ),
          child: const Icon(
            Icons.person_rounded,
            color: Colors.white, size: 36,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          '星辰旅人',
          style: TextStyle(
            fontSize: 20, fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.bgCardLight,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: const Text(
                '♒ 水瓶座',
                style: TextStyle(
                  fontSize: 12, color: AppColors.textTertiary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.bgCardLight,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: const Text(
                '1995.03.15',
                style: TextStyle(
                  fontSize: 12, color: AppColors.textTertiary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _MembershipCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/membership'),
      child: GlassCard(
        borderColor: AppColors.gold.withOpacity(0.3),
        child: Row(
          children: [
            Container(
              width: 48, height: 48,
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.diamond_rounded,
                color: AppColors.bgDarkStart, size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '免费用户',
                    style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '开通会员解锁全部功能',
                    style: TextStyle(
                      fontSize: 13, color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                gradient: AppColors.goldGradient,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: const Text(
                '¥9.9 开通',
                style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w700,
                  color: AppColors.bgDarkStart,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckinCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        children: [
          Row(
            children: [
              const Text('🔥', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              const Text(
                '签到中心',
                style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Text(
                '已连续签到 3 天',
                style: TextStyle(
                  fontSize: 13, color: AppColors.gold,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 签到日历行
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (i) {
              final isChecked = i < 3;
              final isToday = i == 3;
              return Column(
                children: [
                  Text(
                    ['一', '二', '三', '四', '五', '六', '日'][i],
                    style: TextStyle(
                      fontSize: 12,
                      color: isToday
                          ? AppColors.primary
                          : AppColors.textTertiary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isChecked ? AppColors.primaryGradient : null,
                      color: isToday
                          ? AppColors.primary.withOpacity(0.15)
                          : AppColors.bgInput,
                      border: isToday
                          ? Border.all(color: AppColors.primary.withOpacity(0.5))
                          : null,
                    ),
                    child: Center(
                      child: isChecked
                          ? const Icon(Icons.check_rounded,
                              color: Colors.white, size: 16)
                          : Text(
                              '${i + 10}',
                              style: TextStyle(
                                fontSize: 12,
                                color: isToday
                                    ? AppColors.primary
                                    : AppColors.textTertiary,
                              ),
                            ),
                    ),
                  ),
                ],
              );
            }),
          ),
          const SizedBox(height: 14),
          PrimaryButton(
            text: '签到',
            icon: Icons.check_circle_outline_rounded,
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _MenuSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w600,
                color: AppColors.textTertiary, letterSpacing: 1,
              ),
            ),
          ),
          ...items.map((item) => _MenuTile(item: item)),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title, subtitle;
  final String? badge;
  final VoidCallback? onTap;
  _MenuItem(this.icon, this.title, this.subtitle, {this.badge, this.onTap});
}

class _MenuTile extends StatelessWidget {
  final _MenuItem item;
  const _MenuTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(item.icon, color: AppColors.textSecondary, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 15, color: AppColors.textPrimary,
                ),
              ),
            ),
            if (item.badge != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  gradient: AppColors.goldGradient,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  item.badge!,
                  style: const TextStyle(
                    fontSize: 10, fontWeight: FontWeight.w700,
                    color: AppColors.bgDarkStart,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
            if (item.subtitle.isNotEmpty)
              Text(
                item.subtitle,
                style: const TextStyle(
                  fontSize: 13, color: AppColors.textTertiary,
                ),
              ),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }
}
