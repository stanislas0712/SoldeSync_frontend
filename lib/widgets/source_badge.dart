import 'package:flutter/material.dart';
import '../core/models/operator_account.dart';
import '../core/theme/app_theme.dart';

class SourceBadge extends StatelessWidget {
  final TxSource source;

  const SourceBadge({super.key, required this.source});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isAuto = source == TxSource.webhook;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: isAuto ? c.autoBg : c.smsBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isAuto) ...[
            Icon(Icons.check, size: 8, color: c.autoFg),
            const SizedBox(width: 3),
          ],
          Text(
            isAuto ? 'AUTO' : 'SMS',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: isAuto ? c.autoFg : c.smsFg,
            ),
          ),
        ],
      ),
    );
  }
}
