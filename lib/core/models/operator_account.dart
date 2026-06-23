import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum TxSource { webhook, sms }

enum OperatorId { om, moov, x1 }

class OperatorAccount {
  final OperatorId id;
  final String name;
  final String initials;
  final Color brand;
  final int balance;
  final int threshold;
  final TxSource source;
  final String sub;

  const OperatorAccount({
    required this.id,
    required this.name,
    required this.initials,
    required this.brand,
    required this.balance,
    required this.threshold,
    required this.source,
    required this.sub,
  });

  bool get isLow => balance < threshold;
  bool get isAuto => source == TxSource.webhook;
  bool get isSms => source == TxSource.sms;
  bool get isX1 => id == OperatorId.x1;

  double get gaugeRatio => (balance / (threshold * 2.5)).clamp(0.0, 1.0);

  String get balanceStr => _fmt(balance);
  String get thresholdStr => _fmt(threshold);

  static String _fmt(int v) {
    final s = v.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(' ');
      buf.write(s[i]);
    }
    return buf.toString();
  }

  Color gaugeColor({required bool isDark}) {
    if (isLow) {
      return isDark ? AppColors.dWarn : AppColors.lWarn;
    }
    return brand;
  }
}
