import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class SoldeBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const SoldeBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final items = [
      (Icons.home_rounded, Icons.home_outlined, 'Accueil'),
      (Icons.receipt_long_rounded, Icons.receipt_long_outlined, 'Transactions'),
      (Icons.account_balance_wallet_rounded, Icons.account_balance_wallet_outlined, 'Opérateurs'),
      (Icons.bar_chart_rounded, Icons.bar_chart_outlined, 'Statistiques'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: c.navBg,
        border: Border(top: BorderSide(color: c.border, width: 1)),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: Row(
        children: List.generate(items.length, (i) {
          final active = i == currentIndex;
          final (activeIcon, idleIcon, label) = items[i];
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      active ? activeIcon : idleIcon,
                      color: active ? c.navActive : c.navIdle,
                      size: 22,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? c.navActive : c.navIdle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
