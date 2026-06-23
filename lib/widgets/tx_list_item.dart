import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/models/transaction.dart';
import '../core/models/operator_account.dart';
import '../core/theme/app_theme.dart';
import 'source_badge.dart';

class TxListItem extends StatelessWidget {
  final Transaction tx;
  final OperatorAccount operator;
  final VoidCallback? onTap;
  final bool showBorder;
  final bool extended;

  const TxListItem({
    super.key,
    required this.tx,
    required this.operator,
    this.onTap,
    this.showBorder = true,
    this.extended = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isCredit = tx.isCredit;
    final amountColor = isCredit ? c.credit : c.debit;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: showBorder
            ? BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: c.border, width: 1),
                ),
              )
            : null,
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: c.sunken,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                isCredit ? Icons.call_received_rounded : Icons.call_made_rounded,
                color: amountColor,
                size: 18,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tx.label,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: c.fg,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (extended && tx.counterparty != null) ...[
                    const SizedBox(height: 1),
                    Text(
                      tx.counterparty!,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: c.fgMuted,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        margin: const EdgeInsets.only(right: 4),
                        decoration: BoxDecoration(
                          color: operator.brand,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        operator.name,
                        style: TextStyle(fontSize: 11, color: c.fgMuted),
                      ),
                      Text(
                        ' · ${tx.timeStr}',
                        style: TextStyle(fontSize: 11, color: c.fgSubtle),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${isCredit ? '+' : '−'} ${tx.amountStr}',
                  style: GoogleFonts.ibmPlexMono(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: amountColor,
                  ),
                ),
                const SizedBox(height: 4),
                SourceBadge(source: tx.source),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
