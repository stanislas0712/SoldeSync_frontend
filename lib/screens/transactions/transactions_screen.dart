import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/transaction.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/tx_list_item.dart';

class TransactionsScreen extends StatefulWidget {
  final void Function(int txId) onGoDetail;

  const TransactionsScreen({super.key, required this.onGoDetail});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  String _search = '';
  final _opMap = {for (final op in mockOperators) op.id: op};

  List<Transaction> get _filtered {
    if (_search.isEmpty) return mockTransactions;
    final q = _search.toLowerCase();
    return mockTransactions
        .where((t) =>
            t.label.toLowerCase().contains(q) ||
            t.reference.toLowerCase().contains(q) ||
            (t.counterparty?.toLowerCase().contains(q) ?? false))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final groups = groupByDay(_filtered);
    final dayKeys = groups.keys.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(c),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: dayKeys.map((day) {
                final txs = groups[day]!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(2, 20, 2, 8),
                      child: Text(
                        day.toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.7,
                          color: c.fgSubtle,
                        ),
                      ),
                    ),
                    Container(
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 2),
                      child: Column(
                        children: txs.asMap().entries.map((e) {
                          final i = e.key;
                          final tx = e.value;
                          return TxListItem(
                            tx: tx,
                            operator: _opMap[tx.operatorId]!,
                            showBorder: i < txs.length - 1,
                            extended: true,
                            onTap: () => widget.onGoDetail(tx.id),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(AppColorScheme c) {
    return Container(
      color: c.canvas,
      padding: const EdgeInsets.fromLTRB(16, 50, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Transactions',
            style: TextStyle(
              fontFamily: 'Newsreader',
              fontSize: 25,
              fontWeight: FontWeight.w500,
              letterSpacing: -0.2,
              color: c.fgStrong,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            decoration: BoxDecoration(
              color: c.surface,
              border: Border.all(color: c.border),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            child: Row(
              children: [
                Icon(Icons.search_rounded, color: c.fgSubtle, size: 17),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _search = v),
                    style: TextStyle(fontSize: 13, color: c.fg),
                    decoration: InputDecoration(
                      hintText: 'Rechercher une transaction',
                      hintStyle:
                          TextStyle(fontSize: 13, color: c.fgSubtle),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _FilterChip(label: 'Tous', active: true, c: c),
                const SizedBox(width: 8),
                _FilterChip(label: 'Opérateur', c: c),
                const SizedBox(width: 8),
                _FilterChip(label: 'Type', c: c),
                const SizedBox(width: 8),
                _FilterChip(label: 'Période', c: c),
                const SizedBox(width: 8),
                _FilterChip(label: 'Source', c: c),
              ],
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final AppColorScheme c;

  const _FilterChip({required this.label, this.active = false, required this.c});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      decoration: BoxDecoration(
        color: active ? c.brand : c.surface,
        border: active ? null : Border.all(color: c.border),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          if (active) ...[
            Icon(Icons.tune_rounded, size: 13, color: c.brandFg),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: active ? c.brandFg : c.fgMuted,
            ),
          ),
        ],
      ),
    );
  }
}
