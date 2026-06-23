import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/models/operator_account.dart';
import '../core/theme/app_theme.dart';
import 'source_badge.dart';

class OperatorCard extends StatelessWidget {
  final OperatorAccount op;
  final VoidCallback? onTap;
  final bool compact;

  const OperatorCard({
    super.key,
    required this.op,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDark;
    final gaugeColor = op.gaugeColor(isDark: isDark);
    final borderColor = op.isLow
        ? c.warn.withValues(alpha: 0.5)
        : c.border;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: c.surface,
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: c.brand.withValues(alpha: 0.06),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        padding: EdgeInsets.all(compact ? 14 : 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _OpAvatar(op: op, size: compact ? 38 : 42),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            op.name,
                            style: TextStyle(
                              fontSize: compact ? 13.5 : 14,
                              fontWeight: FontWeight.w600,
                              color: c.fg,
                            ),
                          ),
                          const SizedBox(width: 7),
                          SourceBadge(source: op.source),
                        ],
                      ),
                      if (!compact) ...[
                        const SizedBox(height: 2),
                        Text(
                          op.sub,
                          style: TextStyle(fontSize: 11.5, color: c.fgMuted),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      if (compact) ...[
                        const SizedBox(height: 2),
                        Text(
                          GoogleFonts.ibmPlexMono().fontFamily ?? '',
                          style: TextStyle(
                            fontFamily: GoogleFonts.ibmPlexMono().fontFamily,
                            fontSize: 16.5,
                            fontWeight: FontWeight.w600,
                            color: c.fgStrong,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (compact)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Icon(
                        op.isLow
                            ? Icons.trending_down_rounded
                            : Icons.trending_up_rounded,
                        color: op.isLow ? c.debit : c.credit,
                        size: 14,
                      ),
                    ],
                  )
                else
                  const Icon(Icons.chevron_right_rounded, size: 18),
              ],
            ),
            if (compact) ...[
              const SizedBox(height: 8),
              Text(
                op.balanceStr,
                style: GoogleFonts.ibmPlexMono(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w600,
                  color: c.fgStrong,
                ),
              ),
            ] else ...[
              const SizedBox(height: 12),
              Text(
                '${op.balanceStr} FCFA',
                style: GoogleFonts.ibmPlexMono(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: c.fgStrong,
                ),
              ),
            ],
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: op.gaugeRatio,
                backgroundColor: c.track,
                valueColor: AlwaysStoppedAnimation(gaugeColor),
                minHeight: compact ? 7 : 8,
              ),
            ),
            const SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (op.isLow)
                  Row(
                    children: [
                      Icon(Icons.warning_amber_rounded,
                          size: 12, color: c.warnStrong),
                      const SizedBox(width: 4),
                      Text(
                        compact ? 'Float bas' : 'À réapprovisionner',
                        style: TextStyle(
                          fontSize: compact ? 10.5 : 11,
                          fontWeight: FontWeight.w700,
                          color: c.warnStrong,
                        ),
                      ),
                    ],
                  )
                else
                  Text(
                    'Niveau correct',
                    style: TextStyle(
                      fontSize: compact ? 10.5 : 11,
                      color: compact ? c.fgSubtle : c.credit,
                      fontWeight: compact ? null : FontWeight.w600,
                    ),
                  ),
                Text(
                  'Seuil ${op.thresholdStr}',
                  style: TextStyle(fontSize: compact ? 10.5 : 11, color: c.fgSubtle),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OpAvatar extends StatelessWidget {
  final OperatorAccount op;
  final double size;

  const _OpAvatar({required this.op, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: op.brand,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      alignment: Alignment.center,
      child: Text(
        op.initials,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    );
  }
}
