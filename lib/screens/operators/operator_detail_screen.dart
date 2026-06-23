import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/operator_account.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/password_modal.dart';

class OperatorDetailScreen extends StatelessWidget {
  final OperatorAccount op;
  final VoidCallback onBack;

  const OperatorDetailScreen({
    super.key,
    required this.op,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDark;
    final gaugeColor = op.gaugeColor(isDark: isDark);

    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(c),
              const SizedBox(height: 14),
              _buildHeroCard(context, c, gaugeColor),
              if (op.isLow) ...[
                const SizedBox(height: 12),
                _buildLowAlert(c),
              ],
              if (op.isX1) ...[
                const SizedBox(height: 12),
                _buildX1Stats(c),
              ],
              const SizedBox(height: 12),
              _buildChart(c),
              const SizedBox(height: 14),
              _buildReplenishBtn(context, c),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(AppColorScheme c) {
    return Row(
      children: [
        GestureDetector(
          onTap: onBack,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.border),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.arrow_back_ios_new_rounded, color: c.fg, size: 16),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: op.brand,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: Text(
            op.initials,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 9),
        Text(
          op.name,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: c.fg,
          ),
        ),
      ],
    );
  }

  Widget _buildHeroCard(
      BuildContext context, AppColorScheme c, Color gaugeColor) {
    return Container(
      decoration: BoxDecoration(
        color: c.heroBg,
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Float actuel',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: c.heroSub,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                op.balanceStr,
                style: GoogleFonts.newsreader(
                  fontSize: 38,
                  fontWeight: FontWeight.w500,
                  color: c.heroAmount,
                  letterSpacing: -0.02 * 38,
                ),
              ),
              const SizedBox(width: 6),
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  'FCFA',
                  style: GoogleFonts.newsreader(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: c.heroAmount,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: op.gaugeRatio,
              backgroundColor: c.heroFg.withValues(alpha: 0.16),
              valueColor: AlwaysStoppedAnimation(gaugeColor),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Seuil de réapprovisionnement',
                style: TextStyle(fontSize: 11, color: c.heroSub),
              ),
              Text(
                '${op.thresholdStr} FCFA',
                style: TextStyle(
                  fontSize: 11,
                  color: c.heroSub,
                  fontVariations: const [],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLowAlert(AppColorScheme c) {
    return Container(
      decoration: BoxDecoration(
        color: c.warnSoft,
        border: Border.all(color: c.warn.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(13),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: c.warnStrong, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Float sous le seuil — réapprovisionnement recommandé.',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: c.warnStrong,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildX1Stats(AppColorScheme c) {
    final deposited = x1TotalDeposited;
    final withdrawn = x1TotalWithdrawn;
    final net = withdrawn - deposited;
    final isGain = net >= 0;

    String fmt(int v) {
      final s = v.abs().toString();
      final buf = StringBuffer();
      for (var i = 0; i < s.length; i++) {
        if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
        buf.write(s[i]);
      }
      return buf.toString();
    }

    return Column(
      children: [
        Row(
          children: [
            _X1StatCard(
              label: 'TOTAL DÉPOSÉ',
              amount: '− ${fmt(deposited)}',
              sub: 'Mises · FCFA',
              color: c.debit,
              c: c,
            ),
            const SizedBox(width: 10),
            _X1StatCard(
              label: 'TOTAL RETIRÉ',
              amount: '+ ${fmt(withdrawn)}',
              sub: 'Gains · FCFA',
              color: c.credit,
              c: c,
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: c.surface,
            border: Border.all(color: c.border),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: c.brand.withValues(alpha: 0.04),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Résultat net',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: c.fg,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Gains − mises',
                      style: TextStyle(fontSize: 11, color: c.fgSubtle),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: isGain ? c.creditSoft : c.debitSoft,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      isGain ? 'GAIN' : 'PERTE',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: isGain ? c.credit : c.debit,
                      ),
                    ),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    '${isGain ? '+' : '−'} ${fmt(net)}',
                    style: GoogleFonts.ibmPlexMono(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: isGain ? c.credit : c.debit,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildChart(AppColorScheme c) {
    final points = [30.0, 24.0, 40.0, 34.0, 52.0, 46.0, 62.0, 50.0];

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
          Text(
            'Historique du float',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: c.fgStrong,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '14 derniers jours',
            style: TextStyle(fontSize: 11, color: c.fgSubtle),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 80,
            child: CustomPaint(
              painter: _OpChartPainter(
                points: points,
                lineColor: op.brand,
                thresholdY: 0.6,
                warnColor: c.warn,
              ),
              size: const Size(double.infinity, 80),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 12,
                height: 1,
                color: c.warn,
                margin: const EdgeInsets.only(right: 5),
              ),
              Text(
                '- - - seuil de réapprovisionnement',
                style: TextStyle(fontSize: 10, color: c.warnStrong),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReplenishBtn(BuildContext context, AppColorScheme c) {
    return GestureDetector(
      onTap: () async {
        await showPasswordModal(context);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: c.accent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_rounded, size: 17, color: c.lBrand),
            const SizedBox(width: 8),
            Text(
              'Enregistrer un approvisionnement',
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF382200),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _X1StatCard extends StatelessWidget {
  final String label;
  final String amount;
  final String sub;
  final Color color;
  final AppColorScheme c;

  const _X1StatCard({
    required this.label,
    required this.amount,
    required this.sub,
    required this.color,
    required this.c,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: c.brand.withValues(alpha: 0.04),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        padding: const EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: c.fgSubtle,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              amount,
              style: GoogleFonts.ibmPlexMono(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(sub, style: TextStyle(fontSize: 10, color: c.fgSubtle)),
          ],
        ),
      ),
    );
  }
}

class _OpChartPainter extends CustomPainter {
  final List<double> points;
  final Color lineColor;
  final double thresholdY;
  final Color warnColor;

  _OpChartPainter({
    required this.points,
    required this.lineColor,
    required this.thresholdY,
    required this.warnColor,
  });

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

    final threshLine = thresholdY * size.height;
    canvas.drawLine(
      Offset(0, threshLine),
      Offset(size.width, threshLine),
      Paint()
        ..color = warnColor.withValues(alpha: 0.7)
        ..strokeWidth = 1
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..pathEffect = null,
    );

    final linePath = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var p in pts.skip(1)) {
      linePath.lineTo(p.dx, p.dy);
    }

    canvas.drawPath(
      linePath,
      Paint()
        ..color = lineColor
        ..strokeWidth = 2.2
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

extension _Color on AppColorScheme {
  Color get lBrand => const Color(0xFF1A2740);
}
