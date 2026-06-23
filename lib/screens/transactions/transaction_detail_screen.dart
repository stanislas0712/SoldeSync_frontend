import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/operator_account.dart';
import '../../core/theme/app_theme.dart';
import '../../widgets/password_modal.dart';

class TransactionDetailScreen extends StatefulWidget {
  final int txId;
  final VoidCallback onBack;

  const TransactionDetailScreen({
    super.key,
    required this.txId,
    required this.onBack,
  });

  @override
  State<TransactionDetailScreen> createState() =>
      _TransactionDetailScreenState();
}

class _TransactionDetailScreenState extends State<TransactionDetailScreen> {
  bool _smsOpen = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final tx =
        mockTransactions.firstWhere((t) => t.id == widget.txId);
    final op = mockOperators.firstWhere((o) => o.id == tx.operatorId);
    final balancesMatch = tx.soldeSms != null;

    return Scaffold(
      backgroundColor: c.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(c),
              _buildAmountHeader(c, tx, op),
              _buildDetails(c, tx, op),
              const SizedBox(height: 16),
              _buildFloatAfter(c, tx, balancesMatch),
              const SizedBox(height: 16),
              if (tx.rawSms != null) _buildSmsSection(c, tx),
              if (tx.rawSms != null) const SizedBox(height: 16),
              _buildActions(c),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(AppColorScheme c) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onBack,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: c.surface,
                border: Border.all(color: c.border),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.arrow_back_ios_new_rounded,
                  color: c.fg, size: 16),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'Détail de la transaction',
            style:
                TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: c.fg),
          ),
        ],
      ),
    );
  }

  Widget _buildAmountHeader(
      AppColorScheme c, tx, OperatorAccount op) {
    final isCredit = tx.isCredit;
    final color = isCredit ? c.credit : c.debit;
    final softColor = isCredit ? c.creditSoft : c.debitSoft;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: softColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                isCredit
                    ? Icons.call_received_rounded
                    : Icons.call_made_rounded,
                color: color,
                size: 26,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              isCredit ? 'Retrait client · float +' : 'Dépôt client · float −',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
                color: color,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              '${isCredit ? '+' : '−'} ${tx.amountStr}',
              style: GoogleFonts.ibmPlexMono(
                fontSize: 34,
                fontWeight: FontWeight.w600,
                color: color,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isCredit
                      ? 'Retrait effectué pour un client'
                      : 'Dépôt effectué pour un client',
                  style: TextStyle(fontSize: 12.5, color: c.fgMuted),
                ),
                const SizedBox(width: 7),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: c.creditSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.only(right: 4),
                        decoration: BoxDecoration(
                          color: c.credit,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Text(
                        'Confirmé',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: c.credit,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetails(AppColorScheme c, tx, OperatorAccount op) {
    final rows = [
      ('Opérateur', null, op),
      ('Type d\'opération', tx.typeLabel, null),
      if (tx.counterparty != null) ('Contrepartie', tx.counterparty, null),
      ('Référence', tx.reference, null),
      ('Date', tx.dayStr + ' · ' + tx.timeStr, null),
    ];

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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: rows.asMap().entries.map((e) {
          final i = e.key;
          final (label, value, opRef) = e.value;
          return Container(
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(
              border: i < rows.length - 1
                  ? Border(bottom: BorderSide(color: c.border))
                  : null,
            ),
            child: Row(
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12.5, color: c.fgMuted),
                ),
                const Spacer(),
                if (opRef != null)
                  Row(
                    children: [
                      Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: opRef.brand,
                          borderRadius: BorderRadius.circular(7),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          opRef.initials,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        opRef.name,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: c.fg,
                        ),
                      ),
                    ],
                  )
                else
                  Text(
                    value ?? '',
                    style: GoogleFonts.ibmPlexMono(
                      fontSize: label == 'Référence' ? 12.5 : 13,
                      fontWeight: FontWeight.w500,
                      color: c.fg,
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFloatAfter(AppColorScheme c, tx, bool matches) {
    final calcBalance = tx.soldeSms ?? 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'FLOAT APRÈS OPÉRATION',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.7,
            color: c.fgSubtle,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _FloatCard(
                icon: Icons.account_balance_wallet_outlined,
                iconColor: c.accentStrong,
                label: 'CALCULÉ PAR L\'APP',
                amount: calcBalance,
                sub: 'FCFA · float restant',
                c: c,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _FloatCard(
                icon: Icons.chat_bubble_outline_rounded,
                iconColor: c.fgMuted,
                label: 'SOLDE OPÉRATEUR',
                amount: calcBalance,
                sub: 'FCFA · indiqué par SMS',
                c: c,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: c.creditSoft,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            children: [
              Icon(Icons.check_rounded, color: c.credit, size: 15),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  matches
                      ? 'Soldes concordants — aucune anomalie détectée'
                      : 'Écart détecté — vérifiez le solde',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: c.credit,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSmsSection(AppColorScheme c, tx) {
    return Container(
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
      child: Column(
        children: [
          GestureDetector(
            onTap: () => setState(() => _smsOpen = !_smsOpen),
            child: Padding(
              padding: const EdgeInsets.all(13),
              child: Row(
                children: [
                  Icon(Icons.sms_outlined, color: c.fgMuted, size: 17),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'SMS d\'origine',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: c.fg,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      border: Border.all(color: c.border),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'PREUVE',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                        color: c.fgSubtle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _smsOpen
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: c.fgSubtle,
                    size: 16,
                  ),
                ],
              ),
            ),
          ),
          if (_smsOpen)
            Padding(
              padding: const EdgeInsets.fromLTRB(15, 0, 15, 15),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: c.sunken,
                  border: Border.all(color: c.border),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  tx.rawSms ?? '',
                  style: GoogleFonts.ibmPlexMono(
                    fontSize: 12,
                    color: c.fgMuted,
                    height: 1.55,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActions(AppColorScheme c) {
    return Column(
      children: [
        _ActionBtn(
          icon: Icons.camera_alt_outlined,
          label: 'Changer la catégorie',
          c: c,
          onTap: () {},
        ),
        const SizedBox(height: 10),
        _ActionBtn(
          icon: Icons.lock_outlined,
          label: 'Modifier ou supprimer — protégé',
          c: c,
          dashed: true,
          onTap: () async {
            await showPasswordModal(context);
          },
        ),
        const SizedBox(height: 9),
        Text(
          'Le mot de passe de solde est requis pour toute modification du float.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 11, color: c.fgSubtle),
        ),
      ],
    );
  }
}

class _FloatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final int amount;
  final String sub;
  final AppColorScheme c;

  const _FloatCard({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.amount,
    required this.sub,
    required this.c,
  });

  String _fmt(int v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Row(
            children: [
              Icon(icon, size: 14, color: iconColor),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                    color: iconColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _fmt(amount),
            style: GoogleFonts.ibmPlexMono(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: c.fgStrong,
            ),
          ),
          const SizedBox(height: 2),
          Text(sub, style: TextStyle(fontSize: 10, color: c.fgSubtle)),
        ],
      ),
    );
  }
}

class _ActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final AppColorScheme c;
  final bool dashed;
  final VoidCallback onTap;

  const _ActionBtn({
    required this.icon,
    required this.label,
    required this.c,
    this.dashed = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: dashed ? c.sunken : c.surface,
          border: dashed
              ? Border.all(
                  color: c.borderStrong,
                  style: BorderStyle.solid,
                )
              : Border.all(color: c.borderStrong),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: dashed ? c.fgMuted : c.fg),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: dashed ? 13 : 13.5,
                fontWeight: FontWeight.w600,
                color: dashed ? c.fgMuted : c.fg,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
