import 'operator_account.dart';

enum TxType {
  depot,    // client deposits cash → float decreases (debit)
  retrait,  // client withdraws cash → float increases (credit)
  envoi,
  reception,
  achatUnite,
  depot1xbet,
  retrait1xbet,
}

class Transaction {
  final int id;
  final OperatorId operatorId;
  final TxType type;
  final int amount;
  final int? soldeSms;
  final String reference;
  final String? counterparty;
  final DateTime date;
  final String? rawSms;
  final TxSource source;

  const Transaction({
    required this.id,
    required this.operatorId,
    required this.type,
    required this.amount,
    this.soldeSms,
    required this.reference,
    this.counterparty,
    required this.date,
    this.rawSms,
    required this.source,
  });

  // Deposits (dépôts) decrease float → debit (red)
  // Withdrawals (retraits) increase float → credit (green)
  bool get isCredit =>
      type == TxType.retrait ||
      type == TxType.reception ||
      type == TxType.retrait1xbet;

  bool get isDebit => !isCredit;

  String get label {
    switch (type) {
      case TxType.depot:
        return 'Dépôt client';
      case TxType.retrait:
        return 'Retrait client';
      case TxType.envoi:
        return 'Transfert envoyé';
      case TxType.reception:
        return 'Transfert reçu';
      case TxType.achatUnite:
        return 'Achat d\'unités';
      case TxType.depot1xbet:
        return 'Mise 1xbet';
      case TxType.retrait1xbet:
        return 'Gain 1xbet';
    }
  }

  String get typeLabel {
    switch (type) {
      case TxType.depot:
        return 'Dépôt client';
      case TxType.retrait:
        return 'Retrait client';
      case TxType.envoi:
        return 'Transfert envoyé';
      case TxType.reception:
        return 'Transfert reçu';
      case TxType.achatUnite:
        return 'Achat d\'unités';
      case TxType.depot1xbet:
        return 'Mise 1xbet';
      case TxType.retrait1xbet:
        return 'Gain 1xbet';
    }
  }

  String get amountStr {
    final v = amount;
    final s = v.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
      buf.write(s[i]);
    }
    return '${buf.toString()} FCFA';
  }

  String get timeStr {
    final h = date.hour.toString().padLeft(2, '0');
    final m = date.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  String get dayStr {
    const months = [
      '', 'janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin',
      'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.'
    ];
    return '${date.day} ${months[date.month]} ${date.year}';
  }
}
