import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/operator_account.dart';
import '../../core/providers/app_provider.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/operator_card.dart';
import '../../widgets/tx_list_item.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onGoTransactions;
  final VoidCallback onGoOperators;
  final void Function(OperatorAccount op) onGoOperatorDetail;
  final void Function(int txId) onGoTxDetail;
  final VoidCallback onGoProfil;

  const DashboardScreen({
    super.key,
    required this.onGoTransactions,
    required this.onGoOperators,
    required this.onGoOperatorDetail,
    required this.onGoTxDetail,
    required this.onGoProfil,
  });

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final c = context.colors;
    final recent = mockTransactions.take(4).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, app, c),
          const SizedBox(height: 18),
          _buildHeroCard(context, c),
          const SizedBox(height: 14),
          _buildWarnAlert(c, context),
          const SizedBox(height: 22),
          _buildOperatorSection(context, c),
          const SizedBox(height: 18),
          _buildChartCard(c),
          const SizedBox(height: 22),
          _buildRecentTxHeader(c),
          const SizedBox(height: 6),
          _buildRecentTxList(context, c, recent),
        ],
      ),
    );
  }

  Widget _buildHeader(
      BuildContext context, AppProvider app, AppColorScheme c) {
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? 'Bonjour 👋'
        : hour < 18
            ? 'Bon après-midi'
            : 'Bonsoir';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                greeting,
                style: GoogleFonts.newsreader(
                  fontSize: 23,
                  fontWeight: FontWeight.w500,
                  color: c.fgStrong,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Boutique Konate & Fils',
                style: TextStyle(fontSize: 12.5, color: c.fgMuted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        _IconBtn(
          icon: app.isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
          onTap: app.toggleTheme,
          c: c,
        ),
        const SizedBox(width: 8),
        _IconBtn(icon: Icons.person_outline_rounded, onTap: onGoProfil, c: c),
      ],
    );
  }

  Widget _buildHeroCard(BuildContext context, AppColorScheme c) {
    final total = totalFloat;
    final inAmt = todayFloatIn;
    final outAmt = todayFloatOut;

    String fmt(int v) {
      final s = v.toString();
      final buf = StringBuffer();
      for (var i = 0; i < s.length; i++) {
        if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
        buf.write(s[i]);
      }
      return buf.toString();
    }

    return Container(
      decoration: BoxDecoration(
        color: c.heroBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: c.brand.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Float total disponible',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.09 * 11,
                    color: c.heroSub,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: c.heroSub.withValues(alpha: 0.4)),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  children: [
                    Icon(Icons.verified_user_outlined,
                        size: 11, color: c.heroSub),
                    const SizedBox(width: 4),
                    Text(
                      'Vérifié',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: c.heroSub,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                fmt(total),
                style: GoogleFonts.newsreader(
                  fontSize: 44,
                  fontWeight: FontWeight.w500,
                  color: c.heroAmount,
                  letterSpacing: -0.02 * 44,
                  height: 1.04,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'FCFA',
                  style: GoogleFonts.newsreader(
                    fontSize: 19,
                    fontWeight: FontWeight.w500,
                    color: c.heroAmount,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.info_outline_rounded, size: 13, color: c.heroSub),
              const SizedBox(width: 5),
              Text(
                'Float calculé par l\'application · 3 opérateurs',
                style: TextStyle(fontSize: 11.5, color: c.heroSub),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _HeroStat(
                label: 'FLOAT ENTRÉ · AUJ.',
                value: '+ ${fmt(inAmt)}',
                sub: 'Retraits · appro.',
                positive: true,
                c: c,
              ),
              const SizedBox(width: 10),
              _HeroStat(
                label: 'FLOAT SORTI · AUJ.',
                value: '− ${fmt(outAmt)}',
                sub: 'Dépôts · unités',
                positive: false,
                c: c,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWarnAlert(AppColorScheme c, BuildContext context) {
    return GestureDetector(
      onTap: () => onGoOperatorDetail(
          mockOperators.firstWhere((o) => o.id == OperatorId.moov)),
      child: Container(
        decoration: BoxDecoration(
          color: c.warnSoft,
          border: Border.all(color: c.warn.withValues(alpha: 0.4)),
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: c.warn.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.warning_amber_rounded,
                  color: c.warnStrong, size: 19),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Float Moov Money bas',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: c.warnStrong,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    '180 000 FCFA restants · seuil 250 000 — pensez à réapprovisionner.',
                    style: TextStyle(fontSize: 11.5, color: c.fgMuted),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: c.warnStrong, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildOperatorSection(BuildContext context, AppColorScheme c) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Float par opérateur',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: c.fgStrong,
              ),
            ),
            GestureDetector(
              onTap: onGoOperators,
              child: Text(
                'Détails',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.accentStrong,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        ...mockOperators.map(
          (op) => Padding(
            padding: const EdgeInsets.only(bottom: 11),
            child: OperatorCard(
              op: op,
              compact: true,
              onTap: () => onGoOperatorDetail(op),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChartCard(AppColorScheme c) {
    final points = [64.0, 56.0, 60.0, 40.0, 46.0, 26.0, 30.0];
    final days = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Auj.'];

    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.border),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: c.brand.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Évolution du float',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: c.fgStrong,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '7 derniers jours · tous opérateurs',
                      style: TextStyle(fontSize: 11, color: c.fgSubtle),
                    ),
                  ],
                ),
              ),
              Text(
                '+ 8,4 %',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: c.credit,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 80,
            child: CustomPaint(
              painter: _LinePainter(points: points, c: c),
              size: const Size(double.infinity, 80),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: days
                .map((d) => Text(d,
                    style: TextStyle(fontSize: 10, color: c.fgSubtle)))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentTxHeader(AppColorScheme c) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Transactions récentes',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: c.fgStrong,
          ),
        ),
        GestureDetector(
          onTap: onGoTransactions,
          child: Row(
            children: [
              Text(
                'Tout voir',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: c.accentStrong,
                ),
              ),
              Icon(Icons.chevron_right_rounded,
                  color: c.accentStrong, size: 14),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecentTxList(
      BuildContext context, AppColorScheme c, List txs) {
    final opMap = {for (final op in mockOperators) op.id: op};
    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        border: Border.all(color: c.border),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: c.brand.withValues(alpha: 0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      child: Column(
        children: txs.asMap().entries.map((e) {
          final i = e.key;
          final tx = e.value;
          return TxListItem(
            tx: tx,
            operator: opMap[tx.operatorId]!,
            showBorder: i < txs.length - 1,
            onTap: () => onGoTxDetail(tx.id),
          );
        }).toList(),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final bool positive;
  final AppColorScheme c;

  const _HeroStat({
    required this.label,
    required this.value,
    required this.sub,
    required this.positive,
    required this.c,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: c.heroFg.withValues(alpha: 0.09),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
                color: c.heroSub,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: GoogleFonts.ibmPlexMono(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: positive
                    ? const Color(0xFF3CD880)
                    : const Color(0xFFDE7848),
              ),
            ),
            const SizedBox(height: 1),
            Text(
              sub,
              style: TextStyle(fontSize: 9.5, color: c.heroSub),
            ),
          ],
        ),
      ),
    );
  }
}

class _IconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final AppColorScheme c;

  const _IconBtn({required this.icon, required this.onTap, required this.c});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, color: c.fgMuted, size: 18),
      ),
    );
  }
}

class _LinePainter extends CustomPainter {
  final List<double> points;
  final AppColorScheme c;

  _LinePainter({required this.points, required this.c});

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;
    final n = points.length;
    final maxY = points.reduce((a, b) => a > b ? a : b);
    final minY = points.reduce((a, b) => a < b ? a : b);
    final range = maxY - minY;

    List<Offset> pts = List.generate(n, (i) {
      final x = i / (n - 1) * size.width;
      final y = range == 0
          ? size.height / 2
          : (points[i] - minY) / range * (size.height - 16) + 8;
      return Offset(x, y);
    });

    final fillPath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var p in pts.skip(1)) {
      fillPath.lineTo(p.dx, p.dy);
    }
    fillPath
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillGrad = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [c.brand.withValues(alpha: 0.22), c.brand.withValues(alpha: 0)],
    ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, Paint()..shader = fillGrad);

    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var p in pts.skip(1)) {
      linePath.lineTo(p.dx, p.dy);
    }

    canvas.drawPath(
      linePath,
      Paint()
        ..color = c.brand
        ..strokeWidth = 2.2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawCircle(
      pts.last,
      3.4,
      Paint()..color = c.accent,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
