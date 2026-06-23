import '../models/operator_account.dart';
import '../models/transaction.dart';
import '../theme/app_colors.dart';

final mockOperators = [
  const OperatorAccount(
    id: OperatorId.om,
    name: 'Orange Money',
    initials: 'OM',
    brand: AppColors.omColor,
    balance: 1245000,
    threshold: 400000,
    source: TxSource.webhook,
    sub: 'API marchande · transactions reçues automatiquement',
  ),
  const OperatorAccount(
    id: OperatorId.moov,
    name: 'Moov Money',
    initials: 'MM',
    brand: AppColors.moovColor,
    balance: 180000,
    threshold: 250000,
    source: TxSource.sms,
    sub: 'Lecture SMS · mise à jour à chaque transaction',
  ),
  const OperatorAccount(
    id: OperatorId.x1,
    name: '1xbet',
    initials: '1X',
    brand: AppColors.x1Color,
    balance: 85000,
    threshold: 100000,
    source: TxSource.sms,
    sub: 'Lecture SMS · mises et gains',
  ),
];

final mockTransactions = [
  Transaction(
    id: 1,
    operatorId: OperatorId.om,
    type: TxType.depot,
    amount: 50000,
    soldeSms: 1245000,
    reference: 'OM-83471',
    counterparty: '226XXXX4521',
    date: DateTime(2026, 6, 23, 14, 32),
    source: TxSource.webhook,
    rawSms:
        'Orange Money: Depot de 50 000 FCFA effectue pour le 226XXXX4521. Frais: 0 FCFA. Votre nouveau solde est de 1 245 000 FCFA. Ref: OM-83471. 23/06/26 14:32.',
  ),
  Transaction(
    id: 2,
    operatorId: OperatorId.om,
    type: TxType.retrait,
    amount: 75000,
    soldeSms: 1295000,
    reference: 'OM-83460',
    counterparty: '226XXXX1234',
    date: DateTime(2026, 6, 23, 12, 15),
    source: TxSource.webhook,
  ),
  Transaction(
    id: 3,
    operatorId: OperatorId.moov,
    type: TxType.depot,
    amount: 25000,
    soldeSms: 180000,
    reference: 'MV-44921',
    counterparty: '226XXXX8877',
    date: DateTime(2026, 6, 23, 10, 48),
    source: TxSource.sms,
    rawSms:
        'Moov Money: Depot de 25 000 FCFA effectue avec succes. Nouveau solde: 180 000 FCFA. Ref: MV-44921.',
  ),
  Transaction(
    id: 4,
    operatorId: OperatorId.om,
    type: TxType.retrait,
    amount: 100000,
    soldeSms: 1370000,
    reference: 'OM-83401',
    counterparty: '226XXXX5599',
    date: DateTime(2026, 6, 22, 17, 20),
    source: TxSource.webhook,
  ),
  Transaction(
    id: 5,
    operatorId: OperatorId.x1,
    type: TxType.retrait1xbet,
    amount: 45000,
    soldeSms: 85000,
    reference: 'XB-10293',
    date: DateTime(2026, 6, 22, 15, 10),
    source: TxSource.sms,
    rawSms:
        '1xbet: Retrait de 45 000 FCFA effectue. Nouveau solde: 85 000 FCFA. Ref: XB-10293.',
  ),
  Transaction(
    id: 6,
    operatorId: OperatorId.x1,
    type: TxType.depot1xbet,
    amount: 30000,
    soldeSms: 40000,
    reference: 'XB-10280',
    date: DateTime(2026, 6, 22, 14, 05),
    source: TxSource.sms,
  ),
  Transaction(
    id: 7,
    operatorId: OperatorId.om,
    type: TxType.depot,
    amount: 15000,
    soldeSms: 1270000,
    reference: 'OM-83395',
    counterparty: '226XXXX3310',
    date: DateTime(2026, 6, 22, 11, 33),
    source: TxSource.webhook,
  ),
  Transaction(
    id: 8,
    operatorId: OperatorId.moov,
    type: TxType.retrait,
    amount: 60000,
    soldeSms: 205000,
    reference: 'MV-44870',
    counterparty: '226XXXX6641',
    date: DateTime(2026, 6, 21, 16, 44),
    source: TxSource.sms,
  ),
  Transaction(
    id: 9,
    operatorId: OperatorId.om,
    type: TxType.depot,
    amount: 200000,
    soldeSms: 1210000,
    reference: 'OM-83300',
    counterparty: '226XXXX0012',
    date: DateTime(2026, 6, 21, 9, 0),
    source: TxSource.webhook,
  ),
];

// Grouped by day for transactions screen
Map<String, List<Transaction>> groupByDay(List<Transaction> txs) {
  final map = <String, List<Transaction>>{};
  for (final tx in txs) {
    final key = tx.dayStr;
    map.putIfAbsent(key, () => []).add(tx);
  }
  return map;
}

// Daily in/out totals for today
int get todayFloatIn {
  final today = DateTime(2026, 6, 23);
  return mockTransactions
      .where((t) =>
          t.date.year == today.year &&
          t.date.month == today.month &&
          t.date.day == today.day &&
          t.isCredit)
      .fold(0, (s, t) => s + t.amount);
}

int get todayFloatOut {
  final today = DateTime(2026, 6, 23);
  return mockTransactions
      .where((t) =>
          t.date.year == today.year &&
          t.date.month == today.month &&
          t.date.day == today.day &&
          t.isDebit)
      .fold(0, (s, t) => s + t.amount);
}

int get totalFloat =>
    mockOperators.fold(0, (s, op) => s + op.balance);

// 1xbet net result
int get x1TotalDeposited => mockTransactions
    .where((t) => t.operatorId == OperatorId.x1 && t.isDebit)
    .fold(0, (s, t) => s + t.amount);

int get x1TotalWithdrawn => mockTransactions
    .where((t) => t.operatorId == OperatorId.x1 && t.isCredit)
    .fold(0, (s, t) => s + t.amount);
