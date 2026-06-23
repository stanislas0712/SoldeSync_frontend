import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/operator_account.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/operator_card.dart';

class OperatorsScreen extends StatelessWidget {
  final void Function(OperatorAccount op) onGoDetail;

  const OperatorsScreen({super.key, required this.onGoDetail});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Opérateurs',
            style: GoogleFonts.newsreader(
              fontSize: 25,
              fontWeight: FontWeight.w500,
              color: c.fgStrong,
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'Float et seuils de réapprovisionnement',
            style: TextStyle(fontSize: 12.5, color: c.fgMuted),
          ),
          const SizedBox(height: 16),
          ...mockOperators.map(
            (op) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OperatorCard(
                op: op,
                onTap: () => onGoDetail(op),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
