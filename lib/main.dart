import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const AiFortuneApp());
}

// ═══════════════════════════════════════════════════
//  根组件
// ═══════════════════════════════════════════════════
class AiFortuneApp extends StatelessWidget {
  const AiFortuneApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI解签',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: K.bgStart,
        colorScheme: const ColorScheme.dark(primary: K.purple, secondary: K.gold, surface: K.card),
        useMaterial3: true,
      ),
      home: const MainShell(),
      routes: {
        '/membership': (_) => const MembershipPage(),
        '/history': (_) => const HistoryPage(),
      },
    );
  }
}

// ═══════════════════════════════════════════════════
//  颜色常量
// ═══════════════════════════════════════════════════
class K {
  static const purple = Color(0xFF6C5CE7);
  static const purpleLight = Color(0xFF8B7EF0);
  static const gold = Color(0xFFFFD700);
  static const goldDark = Color(0xFFD4A800);
  static const bgStart = Color(0xFF0D0D1A);
  static const bgEnd = Color(0xFF16213E);
  static const card = Color(0xFF1E1E38);
  static const cardLight = Color(0xFF2A2A4A);
  static const input = Color(0xFF252545);
  static const t1 = Color(0xFFFFFFFF);
  static const t2 = Color(0xFFB8B8D1);
  static const t3 = Color(0xFF7B7B9E);
  static const ok = Color(0xFF2ED573);
  static const warn = Color(0xFFFFA502);
  static const err = Color(0xFFFF4757);
  static const info = Color(0xFF3498DB);
  static const bg = LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [bgStart, bgEnd]);
  static const pgr = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF6C5CE7), Color(0xFF4834D4)]);
  static const ggr = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFFFD700), Color(0xFFD4A800)]);
  static const cgr = LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF1E1E38), Color(0xFF252545)]);
}

// ═══════════════════════════════════════════════════
//  星空背景
// ═══════════════════════════════════════════════════
class Sky extends StatefulWidget {
  final Widget child;
  final int n;
  const Sky({super.key, required this.child, this.n = 50});
  @override
  State<Sky> createState() => _SkyS();
}

class _SkyS extends State<Sky> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();
  late final List<List<double>> _s = List.generate(widget.n, (_) {
    final r = Random();
    return [r.nextDouble(), r.nextDouble(), r.nextDouble() * 2 + 0.5, r.nextDouble() * 0.3 + 0.1, r.nextDouble() * 0.6 + 0.2];
  });
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Container(
    decoration: const BoxDecoration(gradient: K.bg),
    child: AnimatedBuilder(animation: _c, builder: (_, __) => CustomPaint(painter: _SP(_s, _c.value), child: widget.child)),
  );
}

class _SP extends CustomPainter {
  final List<List<double>> s;
  final double t;
  _SP(this.s, this.t);
  @override
  void paint(Canvas c, Size sz) {
    for (final p in s) {
      final o = (sin((t + p[3]) * pi * 2) * 0.3 + 0.7).clamp(0.0, 1.0) * p[4];
      c.drawCircle(Offset(p[0] * sz.width, p[1] * sz.height), p[2],
        Paint()..color = Colors.white.withOpacity(o)..maskFilter = MaskFilter.blur(BlurStyle.normal, p[2] * 0.8));
    }
  }
  @override
  bool shouldRepaint(_SP o) => o.t != t;
}

// ═══════════════════════════════════════════════════
//  通用组件
// ═══════════════════════════════════════════════════
class GCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? p, m;
  final Color? bc;
  const GCard({super.key, required this.child, this.p, this.m, this.bc});
  @override
  Widget build(BuildContext context) => Container(
    margin: m ?? const EdgeInsets.symmetric(horizontal: 20),
    padding: p ?? const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: K.cgr, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: bc ?? K.purple.withOpacity(0.15)),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 8))],
    ),
    child: child,
  );
}

class GoldBtn extends StatefulWidget {
  final String text;
  final VoidCallback? onTap;
  final IconData? icon;
  final double? w;
  const GoldBtn({super.key, required this.text, this.onTap, this.icon, this.w});
  @override
  State<GoldBtn> createState() => _GoldBtnS();
}

class _GoldBtnS extends State<GoldBtn> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: widget.onTap,
    child: AnimatedBuilder(animation: _c, builder: (_, __) => Container(
      width: widget.w ?? double.infinity, height: 54,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-1 + 2 * _c.value, 0), end: Alignment(1 + 2 * _c.value, 0),
          colors: const [Color(0xFFD4A800), Color(0xFFFFD700), Color(0xFFFFE44D), Color(0xFFFFD700), Color(0xFFD4A800)],
          stops: const [0, .3, .5, .7, 1],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: K.gold.withOpacity(0.3), blurRadius: 20, spreadRadius: 1)],
      ),
      child: Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (widget.icon != null) ...[Icon(widget.icon, color: K.bgStart, size: 20), const SizedBox(width: 8)],
        Text(widget.text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: K.bgStart, letterSpacing: 1)),
      ])),
    )),
  );
}

class PBtn extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final IconData? icon;
  const PBtn({super.key, required this.text, this.onTap, this.icon});
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity, height: 50,
      decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: K.purple.withOpacity(0.4), blurRadius: 24, spreadRadius: 2)]),
      child: Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, color: Colors.white, size: 18), const SizedBox(width: 8)],
        Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white, letterSpacing: 1)),
      ])),
    ),
  );
}

class Stars extends StatelessWidget {
  final int n;
  final double sz;
  final Color? c;
  const Stars({super.key, required this.n, this.sz = 18, this.c});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: List.generate(5, (i) =>
    Padding(padding: const EdgeInsets.only(right: 2), child: Icon(
      i < n ? Icons.star_rounded : Icons.star_outline_rounded, size: sz,
      color: i < n ? (c ?? K.gold) : K.t3.withOpacity(0.3)))));
}

class Lock extends StatelessWidget {
  const Lock({super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(color: K.gold.withOpacity(0.15), borderRadius: BorderRadius.circular(99), border: Border.all(color: K.gold.withOpacity(0.3))),
    child: const Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.lock_rounded, size: 12, color: K.gold), SizedBox(width: 4),
      Text('会员', style: TextStyle(fontSize: 11, color: K.gold, fontWeight: FontWeight.w600)),
    ]),
  );
}

class Glow extends StatelessWidget {
  const Glow({super.key});
  @override
  Widget build(BuildContext context) => Container(height: 1, margin: const EdgeInsets.symmetric(vertical: 16),
    decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, K.purple.withOpacity(0.3), Colors.transparent])));
}

// ═══════════════════════════════════════════════════
//  底部导航
// ═══════════════════════════════════════════════════
class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => MainShellState();
}

class MainShellState extends State<MainShell> {
  int idx = 0;
  final _pages = const [FortunePage(), DivinationPage(), ProfilePage()];

  void switchTab(int i) => setState(() => idx = i);

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: idx, children: _pages),
    extendBody: true,
    bottomNavigationBar: Container(
      decoration: BoxDecoration(
        color: K.bgStart.withOpacity(0.95),
        border: Border(top: BorderSide(color: K.purple.withOpacity(0.15), width: 0.5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, -5))],
      ),
      child: SafeArea(child: Padding(padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _tab(Icons.auto_awesome, '今日', 0),
          _center(Icons.style_rounded, 1),
          _tab(Icons.person_outline_rounded, '我的', 2),
        ]))),
    ),
  );

  Widget _tab(IconData ic, String lb, int i) {
    final a = idx == i;
    return GestureDetector(onTap: () => switchTab(i), behavior: HitTestBehavior.opaque,
      child: SizedBox(width: 64, child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(ic, color: a ? K.purple : K.t3, size: 24), const SizedBox(height: 4),
        Text(lb, style: TextStyle(fontSize: 11, fontWeight: a ? FontWeight.w600 : FontWeight.w400, color: a ? K.purple : K.t3)),
      ])));
  }

  Widget _center(IconData ic, int i) {
    final a = idx == i;
    return GestureDetector(onTap: () => switchTab(i),
      child: Container(width: 56, height: 56,
        decoration: BoxDecoration(
          gradient: a ? K.pgr : const LinearGradient(colors: [K.cardLight, K.card]), shape: BoxShape.circle,
          boxShadow: a ? [BoxShadow(color: K.purple.withOpacity(0.4), blurRadius: 24, spreadRadius: 2)] : null),
        child: Icon(ic, color: a ? Colors.white : K.t3, size: 26)));
  }
}

// ═══════════════════════════════════════════════════
//  Tab1 - 今日运势
// ═══════════════════════════════════════════════════
class FortunePage extends StatelessWidget {
  const FortunePage({super.key});
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Sky(child: CustomScrollView(physics: const BouncingScrollPhysics(), slivers: [
      SliverToBoxAdapter(child: Padding(padding: EdgeInsets.only(top: top + 12, left: 20, right: 20, bottom: 8),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Row(children: [
            Container(width: 32, height: 32, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18)),
            const SizedBox(width: 10),
            const Text('AI解签', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: K.t1, letterSpacing: 2)),
          ]),
          Container(width: 36, height: 36, decoration: BoxDecoration(shape: BoxShape.circle,
            border: Border.all(color: K.purple.withOpacity(0.5), width: 1.5), gradient: K.cgr),
            child: const Icon(Icons.person_outline_rounded, color: K.t2, size: 20)),
        ]))),
      const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(vertical: 24), child: ScoreRing(score: 78))),
      const SliverToBoxAdapter(child: DimCard()),
      const SliverToBoxAdapter(child: SizedBox(height: 16)),
      const SliverToBoxAdapter(child: TrendCard()),
      const SliverToBoxAdapter(child: SizedBox(height: 16)),
      const SliverToBoxAdapter(child: AudioBar()),
      const SliverToBoxAdapter(child: SizedBox(height: 16)),
      const SliverToBoxAdapter(child: SignCard()),
      const SliverToBoxAdapter(child: SizedBox(height: 16)),
      const SliverToBoxAdapter(child: QuickGrid()),
      const SliverToBoxAdapter(child: SizedBox(height: 120)),
    ]));
  }
}

// ── 评分圆环 ──────────────────────────────
class ScoreRing extends StatefulWidget {
  final int score;
  const ScoreRing({super.key, required this.score});
  @override
  State<ScoreRing> createState() => _ScoreRingS();
}

class _ScoreRingS extends State<ScoreRing> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..forward();
  late final _sa = Tween<double>(begin: 0, end: widget.score.toDouble()).animate(CurvedAnimation(parent: _c, curve: const Interval(0, .8, curve: Curves.easeOutCubic)));
  late final _ra = Tween<double>(begin: 0, end: widget.score / 100).animate(CurvedAnimation(parent: _c, curve: const Interval(.1, 1, curve: Curves.easeOutCubic)));
  @override
  void dispose() { _c.dispose(); super.dispose(); }

  Color _co(int s) => s >= 90 ? K.gold : s >= 75 ? K.ok : s >= 50 ? K.info : s >= 25 ? K.warn : K.err;
  String _lb(int s) => s >= 90 ? '大吉' : s >= 75 ? '吉' : s >= 50 ? '平' : s >= 25 ? '凶' : '大凶';

  @override
  Widget build(BuildContext context) {
    final co = _co(widget.score);
    return AnimatedBuilder(animation: _c, builder: (_, __) => Column(children: [
      Text('2026年2月12日 · 星期四', style: TextStyle(fontSize: 13, color: K.t3, letterSpacing: 1)),
      const SizedBox(height: 8),
      const Text('今日综合运势', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: K.t1, letterSpacing: 2)),
      const SizedBox(height: 24),
      SizedBox(width: 200, height: 200, child: Stack(alignment: Alignment.center, children: [
        Container(width: 190, height: 190, decoration: BoxDecoration(shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: co.withOpacity(0.15), blurRadius: 40, spreadRadius: 5)])),
        CustomPaint(size: const Size(180, 180), painter: RingP(_ra.value, co)),
        Column(mainAxisSize: MainAxisSize.min, children: [
          Text('${_sa.value.toInt()}', style: TextStyle(fontSize: 52, fontWeight: FontWeight.w700, color: co, height: 1, letterSpacing: 2)),
          const SizedBox(height: 4),
          Text('分', style: TextStyle(fontSize: 14, color: co.withOpacity(0.7))),
        ]),
      ])),
      const SizedBox(height: 16),
      Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(color: co.withOpacity(0.12), borderRadius: BorderRadius.circular(99), border: Border.all(color: co.withOpacity(0.3))),
        child: Text(_lb(widget.score), style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: co, letterSpacing: 4))),
      const SizedBox(height: 12),
      Stars(n: 4, sz: 22, c: co),
    ]));
  }
}

class RingP extends CustomPainter {
  final double p;
  final Color co;
  RingP(this.p, this.co);
  @override
  void paint(Canvas c, Size s) {
    final ct = Offset(s.width / 2, s.height / 2);
    final r = s.width / 2;
    c.drawCircle(ct, r - 4, Paint()..color = Colors.white.withOpacity(0.05)..style = PaintingStyle.stroke..strokeWidth = 8..strokeCap = StrokeCap.round);
    c.drawArc(Rect.fromCircle(center: ct, radius: r - 4), -pi / 2, 2 * pi * p, false,
      Paint()..shader = SweepGradient(startAngle: -pi / 2, endAngle: 3 * pi / 2, colors: [co.withOpacity(0.3), co, co]).createShader(Rect.fromCircle(center: ct, radius: r))
        ..style = PaintingStyle.stroke..strokeWidth = 8..strokeCap = StrokeCap.round);
    if (p > 0.01) {
      final a = -pi / 2 + 2 * pi * p;
      c.drawCircle(Offset(ct.dx + (r - 4) * cos(a), ct.dy + (r - 4) * sin(a)), 4, Paint()..color = co..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8));
    }
  }
  @override
  bool shouldRepaint(RingP o) => o.p != p;
}

// ── 四维运势 ──────────────────────────────
class DimCard extends StatefulWidget {
  const DimCard({super.key});
  @override
  State<DimCard> createState() => _DimCardS();
}

class _DimCardS extends State<DimCard> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward();
  static const _d = [
    ('事业', Icons.work_outline_rounded, 4, K.purple),
    ('感情', Icons.favorite_outline_rounded, 3, Color(0xFFFF6B81)),
    ('财运', Icons.account_balance_wallet_outlined, 5, K.gold),
    ('健康', Icons.spa_outlined, 3, K.ok),
  ];
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => GCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Row(children: [Container(width: 4, height: 18, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 10), const Text('四维运势', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: K.t1))]),
    const SizedBox(height: 20),
    ...List.generate(4, (i) {
      final d = _d[i];
      return AnimatedBuilder(animation: _c, builder: (_, __) {
        final t = Curves.easeOutCubic.transform(((_c.value - i * .15) / (1 - i * .15)).clamp(0.0, 1.0));
        return Opacity(opacity: t, child: Transform.translate(offset: Offset(20 * (1 - t), 0),
          child: Padding(padding: const EdgeInsets.only(bottom: 14), child: Row(children: [
            Icon(d.$2, color: d.$4, size: 20), const SizedBox(width: 10),
            SizedBox(width: 36, child: Text(d.$1, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: K.t1))),
            const SizedBox(width: 12), Expanded(child: Stars(n: d.$3, c: d.$4)),
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: d.$4.withOpacity(0.1), borderRadius: BorderRadius.circular(99)),
              child: Text('${d.$3 * 20}%', style: TextStyle(fontSize: 12, color: d.$4, fontWeight: FontWeight.w600))),
          ]))));
      });
    }),
  ]));
}

// ── 趋势图 ──────────────────────────────
class TrendCard extends StatelessWidget {
  const TrendCard({super.key});
  @override
  Widget build(BuildContext context) => GCard(child: Column(children: [
    Row(children: [Container(width: 4, height: 18, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(2))),
      const SizedBox(width: 10), const Text('本周运势趋势', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: K.t1)),
      const Spacer(), const Lock()]),
    const SizedBox(height: 20),
    Stack(children: [
      SizedBox(height: 100, child: CustomPaint(size: const Size(double.infinity, 100), painter: _TP())),
      Positioned.fill(child: Container(decoration: BoxDecoration(color: K.card.withOpacity(0.7), borderRadius: BorderRadius.circular(12)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.lock_outline_rounded, color: K.gold, size: 28), const SizedBox(height: 8),
          Text('开通会员查看完整趋势', style: TextStyle(fontSize: 14, color: K.t2))]))),
    ]),
    const SizedBox(height: 12),
    Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: K.info.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
      child: Row(children: [const Text('💡', style: TextStyle(fontSize: 14)), const SizedBox(width: 8),
        Text('明天(周四)运势回升!', style: TextStyle(fontSize: 14, color: K.info))])),
  ]));
}

class _TP extends CustomPainter {
  @override
  void paint(Canvas c, Size s) {
    final pts = [0.6, 0.7, 0.5, 0.78, 0.65, 0.8, 0.72];
    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = i * s.width / (pts.length - 1), y = s.height * (1 - pts[i]);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    c.drawPath(path, Paint()..color = K.purple.withOpacity(0.5)..style = PaintingStyle.stroke..strokeWidth = 2);
  }
  @override
  bool shouldRepaint(_) => false;
}

// ── 播报条 ──────────────────────────────
class AudioBar extends StatefulWidget {
  const AudioBar({super.key});
  @override
  State<AudioBar> createState() => _AudioBarS();
}

class _AudioBarS extends State<AudioBar> {
  bool _p = false;
  @override
  Widget build(BuildContext context) => GCard(p: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), child: Row(children: [
    GestureDetector(onTap: () => setState(() => _p = !_p),
      child: Container(width: 40, height: 40, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(12)),
        child: Icon(_p ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 22))),
    const SizedBox(width: 14),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Icon(Icons.graphic_eq_rounded, color: K.purple, size: 16), const SizedBox(width: 6),
        const Text('AI语音播报', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: K.t1)),
        const SizedBox(width: 8), Text('30秒精华版', style: TextStyle(fontSize: 11, color: K.t3))]),
      const SizedBox(height: 6),
      ClipRRect(borderRadius: BorderRadius.circular(2),
        child: const LinearProgressIndicator(value: 0, backgroundColor: K.input, valueColor: AlwaysStoppedAnimation(K.purple), minHeight: 3)),
    ])),
    const SizedBox(width: 10), Text('0:30', style: TextStyle(fontSize: 11, color: K.t3)),
  ]));
}

// ── 每日一签 ──────────────────────────────
class SignCard extends StatefulWidget {
  const SignCard({super.key});
  @override
  State<SignCard> createState() => _SignCardS();
}

class _SignCardS extends State<SignCard> with SingleTickerProviderStateMixin {
  bool _done = false;
  late final _shake = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
  @override
  void dispose() { _shake.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => GCard(bc: K.gold.withOpacity(0.2), child: Column(children: [
    Row(children: [const Text('🎋', style: TextStyle(fontSize: 22)), const SizedBox(width: 10),
      const Text('每日一签', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: K.t1)),
      const Spacer(), if (!_done) Text('今日可抽 1 次', style: TextStyle(fontSize: 12, color: K.gold))]),
    const SizedBox(height: 20),
    if (!_done) ...[
      AnimatedBuilder(animation: _shake, builder: (_, __) {
        final v = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _shake, curve: Curves.elasticOut)).value;
        return Transform.translate(offset: Offset(sin(v * pi * 6) * 8, 0),
          child: Container(width: 80, height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [K.gold.withOpacity(0.15), K.gold.withOpacity(0.05)]),
              borderRadius: BorderRadius.circular(12), border: Border.all(color: K.gold.withOpacity(0.3))),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.auto_awesome, color: K.gold.withOpacity(0.6), size: 32), const SizedBox(height: 8),
              Text('签', style: TextStyle(fontSize: 24, color: K.gold.withOpacity(0.5), fontWeight: FontWeight.w700))])));
      }),
      const SizedBox(height: 20),
      GoldBtn(text: '摇签', icon: Icons.auto_awesome, w: 160, onTap: () => _shake.forward(from: 0).then((_) => setState(() => _done = true))),
    ] else const _SignRes(),
  ]));
}

class _SignRes extends StatefulWidget {
  const _SignRes();
  @override
  State<_SignRes> createState() => _SignResS();
}

class _SignResS extends State<_SignRes> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _c, builder: (_, __) {
    final o = Curves.easeOut.transform(_c.value);
    final s = 0.8 + 0.2 * Curves.easeOutBack.transform(_c.value);
    return Opacity(opacity: o, child: Transform.scale(scale: s,
      child: Container(padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [K.gold.withOpacity(0.08), K.purple.withOpacity(0.05)]),
          borderRadius: BorderRadius.circular(16), border: Border.all(color: K.gold.withOpacity(0.2))),
        child: Column(children: [
          Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(color: K.ok.withOpacity(0.15), borderRadius: BorderRadius.circular(99), border: Border.all(color: K.ok.withOpacity(0.4))),
            child: const Text('上签 · 吉', style: TextStyle(color: K.ok, fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 2))),
          const SizedBox(height: 16),
          Text('第二十三签', style: TextStyle(fontSize: 12, color: K.t3, letterSpacing: 2)),
          const SizedBox(height: 10),
          const Text('云开月出照天清\n此际光明正可行\n莫把前途心自误\n一番风雨一番晴',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: K.t1, height: 2.0, letterSpacing: 1)),
          const Glow(),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(width: 24, height: 24, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(6)),
              child: const Icon(Icons.auto_awesome, size: 14, color: Colors.white)),
            const SizedBox(width: 10),
            Expanded(child: Text('AI解读：困难即将过去，光明就在前方。此签暗示你当前的迷茫是暂时的，只要坚持本心，好运自会降临。',
              style: TextStyle(fontSize: 14, color: K.t2, height: 1.7))),
          ]),
        ]))));
  });
}

// ── 快速入口 ──────────────────────────────
class QuickGrid extends StatelessWidget {
  const QuickGrid({super.key});
  @override
  Widget build(BuildContext context) {
    const e = [('💼', '要不要跳槽?', '职业决策', K.purple), ('💕', '该不该表白?', '感情决策', Color(0xFFFF6B81)),
      ('💰', '投资能做吗?', '财务决策', K.gold), ('🤔', '自定义提问', '其他场景', K.info)];
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [Container(width: 4, height: 18, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 10), const Text('快速占卜', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: K.t1))]),
      const SizedBox(height: 14),
      GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.6,
        children: e.map((d) => GestureDetector(
          onTap: () => context.findAncestorStateOfType<MainShellState>()?.switchTab(1),
          child: Container(padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [d.$4.withOpacity(0.08), K.card]),
              borderRadius: BorderRadius.circular(16), border: Border.all(color: d.$4.withOpacity(0.15))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(d.$1, style: const TextStyle(fontSize: 24)), const SizedBox(height: 6),
              Text(d.$2, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: K.t1)), const SizedBox(height: 2),
              Text(d.$3, style: TextStyle(fontSize: 11, color: K.t3)),
            ])))).toList()),
    ]));
  }
}

// ═══════════════════════════════════════════════════
//  Tab2 - 占卜对话页
// ═══════════════════════════════════════════════════
class DivinationPage extends StatefulWidget {
  const DivinationPage({super.key});
  @override
  State<DivinationPage> createState() => _DivPageS();
}

class _DivPageS extends State<DivinationPage> {
  final _tc = TextEditingController();
  final _sc = ScrollController();
  final _fn = FocusNode();
  final List<_M> _ms = [];
  bool _typing = false;
  int _rd = 0;

  @override
  void initState() { super.initState(); _ms.add(_M(false, '你好呀~ 我是你的AI占卜师 ✨\n\n有什么困惑想问我？可以直接输入，也可以点击下方快捷话题~')); }

  void _send(String t) {
    if (t.trim().isEmpty) return;
    setState(() { _ms.add(_M(true, t)); _tc.clear(); _fn.unfocus(); _typing = true; _rd++; });
    _bot();
    Future.delayed(const Duration(milliseconds: 1200), () { if (!mounted) return;
      setState(() { _typing = false;
        if (_rd >= 3) { _ms.add(_M(false, '好的，我已了解你的情况~\n\n我为你选择了【事业决策牌阵】，正在抽牌...', tarot: true)); }
        else if (_rd == 1) { _ms.add(_M(false, '我理解你的困惑。先问你几个问题~\n\n现在最让你纠结的是什么？', opts: ['A. 薪资待遇', 'B. 发展空间', 'C. 人际关系', 'D. 工作内容'])); }
        else { _ms.add(_M(false, '明白了，新的机会已经有了吗？', opts: ['已经有offer', '还在看机会', '只是想想', '刚开始面试'])); }
      }); _bot();
    });
  }

  void _bot() => Future.delayed(const Duration(milliseconds: 100), () {
    if (_sc.hasClients) _sc.animateTo(_sc.position.maxScrollExtent + 200, duration: const Duration(milliseconds: 350), curve: Curves.easeOut);
  });

  @override
  void dispose() { _tc.dispose(); _sc.dispose(); _fn.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Sky(n: 25, child: Column(children: [
      Container(padding: EdgeInsets.only(top: top + 8, left: 16, right: 16, bottom: 12),
        decoration: BoxDecoration(color: K.bgStart.withOpacity(0.85), border: Border(bottom: BorderSide(color: K.purple.withOpacity(0.1)))),
        child: Row(children: [
          Container(width: 36, height: 36, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.style_rounded, color: Colors.white, size: 20)),
          const SizedBox(width: 12),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('AI占卜', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: K.t1)),
            Text('今日剩余 3 次', style: TextStyle(fontSize: 12, color: K.t3))]),
          const Spacer(),
          GestureDetector(onTap: () { setState(() => _rd = 3); _send('直接占卜'); },
            child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: K.purple.withOpacity(0.15), borderRadius: BorderRadius.circular(99), border: Border.all(color: K.purple.withOpacity(0.3))),
              child: const Text('直接占卜', style: TextStyle(fontSize: 12, color: K.purpleLight, fontWeight: FontWeight.w500)))),
        ])),
      Expanded(child: GestureDetector(onTap: () => _fn.unfocus(),
        child: ListView.builder(controller: _sc, padding: const EdgeInsets.all(16),
          itemCount: _ms.length + (_typing ? 1 : 0),
          itemBuilder: (_, i) => i == _ms.length && _typing ? const _Dots() : _Bub(m: _ms[i], onOpt: _send)))),
      Container(
        padding: EdgeInsets.only(left: 16, right: 16, top: 12, bottom: MediaQuery.of(context).padding.bottom + 80),
        decoration: BoxDecoration(color: K.bgStart.withOpacity(0.9), border: Border(top: BorderSide(color: K.purple.withOpacity(0.1)))),
        child: Row(children: [
          Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(color: K.input, borderRadius: BorderRadius.circular(24), border: Border.all(color: K.purple.withOpacity(0.15))),
            child: TextField(controller: _tc, focusNode: _fn, style: const TextStyle(fontSize: 15, color: K.t1),
              decoration: InputDecoration(hintText: '说点什么...', hintStyle: TextStyle(color: K.t3), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 12)),
              onSubmitted: _send))),
          const SizedBox(width: 10),
          GestureDetector(onTap: () => _send(_tc.text),
            child: Container(width: 44, height: 44, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(14)),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 20))),
        ])),
    ]));
  }
}

class _M {
  final bool u;
  final String t;
  final List<String>? opts;
  final bool tarot;
  _M(this.u, this.t, {this.opts, this.tarot = false});
}

class _Bub extends StatefulWidget {
  final _M m;
  final void Function(String) onOpt;
  const _Bub({required this.m, required this.onOpt});
  @override
  State<_Bub> createState() => _BubS();
}

class _BubS extends State<_Bub> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 500))..forward();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final u = widget.m.u;
    return AnimatedBuilder(animation: _c, builder: (_, __) {
      final p = Curves.easeOutCubic.transform(_c.value);
      return Opacity(opacity: p, child: Transform.translate(offset: Offset(0, 10 * (1 - p)),
        child: Padding(padding: const EdgeInsets.only(bottom: 16), child: Row(
          mainAxisAlignment: u ? MainAxisAlignment.end : MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (!u) ...[Container(width: 34, height: 34, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18)), const SizedBox(width: 10)],
            Flexible(child: Column(crossAxisAlignment: u ? CrossAxisAlignment.end : CrossAxisAlignment.start, children: [
              Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: u ? null : const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF2A2455), Color(0xFF1E1E38)]),
                  color: u ? K.cardLight : null,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(u ? 18 : 4), topRight: Radius.circular(u ? 4 : 18),
                    bottomLeft: const Radius.circular(18), bottomRight: const Radius.circular(18)),
                  border: Border.all(color: u ? K.t3.withOpacity(0.15) : K.purple.withOpacity(0.2))),
                child: Text(widget.m.t, style: TextStyle(fontSize: 15, height: 1.6, color: K.t1.withOpacity(u ? 1 : 0.95)))),
              if (widget.m.opts != null) ...[const SizedBox(height: 10),
                Wrap(spacing: 8, runSpacing: 8, children: widget.m.opts!.map((o) => GestureDetector(onTap: () => widget.onOpt(o),
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(color: K.purple.withOpacity(0.1), borderRadius: BorderRadius.circular(99), border: Border.all(color: K.purple.withOpacity(0.35))),
                    child: Text(o, style: const TextStyle(fontSize: 13, color: K.purpleLight, fontWeight: FontWeight.w500))))).toList())],
              if (widget.m.tarot) ...[const SizedBox(height: 16), const _Tarot()],
            ])),
          ]))));
    });
  }
}

class _Dots extends StatefulWidget {
  const _Dots();
  @override
  State<_Dots> createState() => _DotsS();
}

class _DotsS extends State<_Dots> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 16), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Container(width: 34, height: 34, decoration: BoxDecoration(gradient: K.pgr, borderRadius: BorderRadius.circular(10)),
      child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18)),
    const SizedBox(width: 10),
    Container(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF2A2455), Color(0xFF1E1E38)]),
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(18), bottomLeft: Radius.circular(18), bottomRight: Radius.circular(18)),
        border: Border.all(color: K.purple.withOpacity(0.2))),
      child: AnimatedBuilder(animation: _c, builder: (_, __) => Row(mainAxisSize: MainAxisSize.min, children: List.generate(3, (i) =>
        Container(width: 7, height: 7, margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(shape: BoxShape.circle, color: K.purple.withOpacity(0.3 + 0.7 * ((_c.value - i * 0.3) % 1.0).clamp(0.0, 1.0)))))))),
  ]));
}

class _Tarot extends StatefulWidget {
  const _Tarot();
  @override
  State<_Tarot> createState() => _TarotS();
}

class _TarotS extends State<_Tarot> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..forward();
  @override
  void dispose() { _c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    const cards = [('圣杯八', '逆位', '当前'), ('权杖骑士', '正位', '机会'), ('星币三', '正位', '建议')];
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) {
      final d = i * 0.25;
      return AnimatedBuilder(animation: _c, builder: (_, __) {
        final t = ((_c.value - d) / (1 - d)).clamp(0.0, 1.0);
        final p = Curves.easeOutBack.transform(t);
        return Opacity(opacity: t, child: Transform.scale(scale: 0.5 + 0.5 * p,
          child: Container(width: 80, height: 110, margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [K.purple.withOpacity(0.3), K.card]),
              borderRadius: BorderRadius.circular(10), border: Border.all(color: K.gold.withOpacity(0.4), width: 1.5),
              boxShadow: [BoxShadow(color: K.purple.withOpacity(0.2), blurRadius: 12)]),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text('🃏', style: TextStyle(fontSize: 24)), const SizedBox(height: 4),
              Text(cards[i].$1, style: const TextStyle(fontSize: 12, color: K.t1, fontWeight: FontWeight.w600)),
              Text('(${cards[i].$2})', style: TextStyle(fontSize: 10, color: K.gold.withOpacity(0.7))),
              const SizedBox(height: 4), Text(cards[i].$3, style: TextStyle(fontSize: 9, color: K.t3)),
            ]))));
      });
    }));
  }
}

// ═══════════════════════════════════════════════════
//  Tab3 - 我的
// ═══════════════════════════════════════════════════
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Sky(n: 20, child: SingleChildScrollView(physics: const BouncingScrollPhysics(), child: Column(children: [
      SizedBox(height: top + 20),
      Container(width: 72, height: 72, decoration: BoxDecoration(shape: BoxShape.circle, gradient: K.pgr,
        boxShadow: [BoxShadow(color: K.purple.withOpacity(0.4), blurRadius: 24, spreadRadius: 2)]),
        child: const Icon(Icons.person_rounded, color: Colors.white, size: 36)),
      const SizedBox(height: 12),
      const Text('星辰旅人', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: K.t1)),
      const SizedBox(height: 4),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [_chip('♒ 水瓶座'), const SizedBox(width: 8), _chip('1995.03.15')]),
      const SizedBox(height: 20),
      GestureDetector(onTap: () => Navigator.pushNamed(context, '/membership'),
        child: GCard(bc: K.gold.withOpacity(0.3), child: Row(children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(gradient: K.ggr, borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.diamond_rounded, color: K.bgStart, size: 26)),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('免费用户', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: K.t1)),
            const SizedBox(height: 2), Text('开通会员解锁全部功能', style: TextStyle(fontSize: 13, color: K.t3))])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(gradient: K.ggr, borderRadius: BorderRadius.circular(99)),
            child: const Text('¥9.9 开通', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: K.bgStart))),
        ]))),
      const SizedBox(height: 16),
      _CheckinCard(),
      const SizedBox(height: 16),
      GCard(p: const EdgeInsets.symmetric(vertical: 8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Padding(padding: EdgeInsets.fromLTRB(16, 8, 16, 4), child: Text('我的服务', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: K.t3, letterSpacing: 1))),
        _menu(Icons.history_rounded, '占卜记录', () => Navigator.pushNamed(context, '/history')),
        _menu(Icons.card_membership_rounded, '会员中心', () => Navigator.pushNamed(context, '/membership'), badge: 'VIP'),
        _menu(Icons.people_outline_rounded, '邀请好友', () {}),
      ])),
      const SizedBox(height: 12),
      GCard(p: const EdgeInsets.symmetric(vertical: 8), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Padding(padding: EdgeInsets.fromLTRB(16, 8, 16, 4), child: Text('设置', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: K.t3, letterSpacing: 1))),
        _menu(Icons.notifications_outlined, '消息通知', () {}),
        _menu(Icons.shield_outlined, '隐私设置', () {}),
        _menu(Icons.info_outline_rounded, '关于我们', () {}),
      ])),
      const SizedBox(height: 120),
    ])));
  }

  static Widget _chip(String t) => Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(color: K.cardLight, borderRadius: BorderRadius.circular(99)),
    child: Text(t, style: TextStyle(fontSize: 12, color: K.t3)));

  static Widget _menu(IconData ic, String t, VoidCallback onTap, {String? badge}) => InkWell(onTap: onTap,
    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), child: Row(children: [
      Icon(ic, color: K.t2, size: 22), const SizedBox(width: 14),
      Expanded(child: Text(t, style: const TextStyle(fontSize: 15, color: K.t1))),
      if (badge != null) ...[Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(gradient: K.ggr, borderRadius: BorderRadius.circular(99)),
        child: Text(badge, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: K.bgStart))), const SizedBox(width: 8)],
      const Icon(Icons.chevron_right_rounded, color: K.t3, size: 20),
    ])));
}

class _CheckinCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) => GCard(child: Column(children: [
    Row(children: [const Text('🔥', style: TextStyle(fontSize: 18)), const SizedBox(width: 8),
      const Text('签到中心', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: K.t1)),
      const Spacer(), Text('已连续签到 3 天', style: TextStyle(fontSize: 13, color: K.gold, fontWeight: FontWeight.w500))]),
    const SizedBox(height: 16),
    Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: List.generate(7, (i) {
      final ck = i < 3; final td = i == 3;
      return Column(children: [
        Text(['一','二','三','四','五','六','日'][i], style: TextStyle(fontSize: 12, color: td ? K.purple : K.t3)),
        const SizedBox(height: 6),
        Container(width: 32, height: 32, decoration: BoxDecoration(shape: BoxShape.circle,
          gradient: ck ? K.pgr : null, color: td ? K.purple.withOpacity(0.15) : (ck ? null : K.input),
          border: td ? Border.all(color: K.purple.withOpacity(0.5)) : null),
          child: Center(child: ck ? const Icon(Icons.check_rounded, color: Colors.white, size: 16) :
            Text('${i + 10}', style: TextStyle(fontSize: 12, color: td ? K.purple : K.t3)))),
      ]);
    })),
    const SizedBox(height: 14),
    PBtn(text: '签到', icon: Icons.check_circle_outline_rounded, onTap: () {}),
  ]));
}

// ═══════════════════════════════════════════════════
//  会员中心
// ═══════════════════════════════════════════════════
class MembershipPage extends StatelessWidget {
  const MembershipPage({super.key});
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(body: Sky(child: SingleChildScrollView(physics: const BouncingScrollPhysics(), child: Column(children: [
      Padding(padding: EdgeInsets.only(top: top + 8, left: 8, right: 16, bottom: 8),
        child: Row(children: [
          IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: K.t1, size: 20), onPressed: () => Navigator.pop(context)),
          const Expanded(child: Text('开通会员', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: K.t1))),
          const SizedBox(width: 40)])),
      GCard(child: Row(children: [const Text('💎', style: TextStyle(fontSize: 28)), const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('当前: 免费用户', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: K.t1)),
          const SizedBox(height: 4), Text('剩余AI对话: 2/3次 · 剩余抽签: 0/1次', style: TextStyle(fontSize: 13, color: K.t3))])])),
      const SizedBox(height: 16),
      Container(margin: const EdgeInsets.symmetric(horizontal: 20), padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [K.gold.withOpacity(0.12), K.purple.withOpacity(0.08)]),
          borderRadius: BorderRadius.circular(20), border: Border.all(color: K.gold.withOpacity(0.35), width: 1.5),
          boxShadow: [BoxShadow(color: K.gold.withOpacity(0.1), blurRadius: 24, spreadRadius: 2)]),
        child: Column(children: [
          const Text('🎁 首月特惠', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: K.gold, letterSpacing: 1)),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text('¥', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: K.gold)),
            const Text('9.9', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w700, color: K.gold, height: 1)),
            Text('/月', style: TextStyle(fontSize: 16, color: K.t3))]),
          const SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('原价 ¥29.9/月', style: TextStyle(fontSize: 14, color: K.t3, decoration: TextDecoration.lineThrough, decorationColor: K.t3)),
            const SizedBox(width: 10),
            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: K.err.withOpacity(0.15), borderRadius: BorderRadius.circular(99)),
              child: const Text('省67%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: K.err)))]),
          const SizedBox(height: 16),
          Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(color: K.warn.withOpacity(0.1), borderRadius: BorderRadius.circular(99)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.access_time_rounded, color: K.warn, size: 14), const SizedBox(width: 6),
              Text('23:59:47 后恢复原价', style: TextStyle(fontSize: 13, color: K.warn, fontWeight: FontWeight.w500))]))])),
      const SizedBox(height: 16),
      GCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('✨ 会员专享权益', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: K.gold)),
        const SizedBox(height: 16),
        ...['无限次AI占卜对话', '详细运势解读', '查看所有历史记录', '专属会员客服', '优先体验新功能', '生日月赠送占卜次数'].map((b) => Padding(
          padding: const EdgeInsets.only(bottom: 12), child: Row(children: [
            Container(width: 22, height: 22, decoration: BoxDecoration(gradient: K.ggr, borderRadius: BorderRadius.circular(6)),
              child: const Icon(Icons.check_rounded, color: K.bgStart, size: 14)),
            const SizedBox(width: 12), Text(b, style: const TextStyle(fontSize: 15, color: K.t1))])))
      ])),
      const SizedBox(height: 16),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.people_outline_rounded, color: K.t3, size: 16), const SizedBox(width: 6),
        Text('已有 2,847 人加入会员', style: TextStyle(fontSize: 13, color: K.t3))]),
      const SizedBox(height: 24),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: Column(children: [
        GoldBtn(text: '💳 微信支付 ¥9.9', onTap: () {}),
        const SizedBox(height: 12),
        Text('次月自动续费¥29.9，可随时取消', style: TextStyle(fontSize: 12, color: K.t3.withOpacity(0.6)))])),
      const SizedBox(height: 40),
    ]))));
  }
}

// ═══════════════════════════════════════════════════
//  历史记录
// ═══════════════════════════════════════════════════
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(body: Sky(n: 15, child: Column(children: [
      Padding(padding: EdgeInsets.only(top: top + 8, left: 8, right: 16, bottom: 8),
        child: Row(children: [
          IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: K.t1, size: 20), onPressed: () => Navigator.pop(context)),
          const Expanded(child: Text('我的占卜记录', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: K.t1))),
          const SizedBox(width: 40)])),
      Expanded(child: ListView(padding: const EdgeInsets.fromLTRB(0, 8, 0, 40), children: [
        _dh('今天'), _hi('14:32', '💼', '要不要跳槽?', '结果: 建议3个月内行动...', false),
        _dh('昨天'), _hi('09:15', '💕', '该不该表白?', '结果: 时机已成熟...', false),
        _dh('3天前'), _hi('20:45', '💰', '这个投资能做吗?', '', true),
        _dh('7天前'),
        GCard(m: const EdgeInsets.symmetric(horizontal: 20, vertical: 4), bc: K.gold.withOpacity(0.2),
          child: Column(children: [
            const Icon(Icons.lock_outline_rounded, color: K.gold, size: 36), const SizedBox(height: 10),
            Text('开通会员查看更多历史', style: TextStyle(fontSize: 15, color: K.t2)), const SizedBox(height: 14),
            GoldBtn(text: '立即开通', w: 140, onTap: () => Navigator.pushNamed(context, '/membership'))])),
      ])),
    ])));
  }

  static Widget _dh(String d) => Padding(padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
    child: Row(children: [Icon(Icons.calendar_today_rounded, color: K.t3, size: 14), const SizedBox(width: 6),
      Text(d, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: K.t3, letterSpacing: 1))]));

  static Widget _hi(String time, String emoji, String q, String preview, bool locked) => GCard(
    m: const EdgeInsets.symmetric(horizontal: 20, vertical: 4), p: const EdgeInsets.all(16),
    child: locked
      ? Column(children: [
          Row(children: [Text(time, style: TextStyle(fontSize: 12, color: K.t3)), const SizedBox(width: 8),
            Text(emoji, style: const TextStyle(fontSize: 16)), const SizedBox(width: 8),
            Text(q, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: K.t1))]),
          const SizedBox(height: 12),
          Container(padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: K.gold.withOpacity(0.06), borderRadius: BorderRadius.circular(10), border: Border.all(color: K.gold.withOpacity(0.15))),
            child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.lock_rounded, color: K.gold, size: 16), SizedBox(width: 8),
              Text('会员可见', style: TextStyle(fontSize: 14, color: K.gold, fontWeight: FontWeight.w500))]))])
      : Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Text(time, style: TextStyle(fontSize: 12, color: K.t3)), const SizedBox(width: 8),
              Text(emoji, style: const TextStyle(fontSize: 16)), const SizedBox(width: 8),
              Text(q, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: K.t1))]),
            const SizedBox(height: 6),
            Text(preview, style: TextStyle(fontSize: 13, color: K.t2), maxLines: 1, overflow: TextOverflow.ellipsis)])),
          Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: K.purple.withOpacity(0.1), borderRadius: BorderRadius.circular(99)),
            child: const Text('查看详情', style: TextStyle(fontSize: 12, color: K.purpleLight, fontWeight: FontWeight.w500)))]),
  );
}
