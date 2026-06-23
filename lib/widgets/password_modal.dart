import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

Future<bool> showPasswordModal(BuildContext context) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _PasswordSheet(),
  );
  return result ?? false;
}

class _PasswordSheet extends StatefulWidget {
  const _PasswordSheet();

  @override
  State<_PasswordSheet> createState() => _PasswordSheetState();
}

class _PasswordSheetState extends State<_PasswordSheet> {
  String _pin = '';
  bool _error = false;

  void _onKey(String digit) {
    if (_pin.length >= 4) return;
    setState(() {
      _pin += digit;
      _error = false;
    });
    if (_pin.length == 4) _validate();
  }

  void _onDelete() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _validate() {
    if (_pin == '1234') {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _error = true;
        _pin = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      margin: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.4,
      ),
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: c.border,
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: c.sunken,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.lock_rounded, color: c.fgMuted, size: 18),
              ),
              const SizedBox(width: 10),
              Text(
                'Mot de passe de solde',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: c.fgStrong,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Entrez votre code pour continuer',
            style: TextStyle(fontSize: 13, color: c.fgMuted),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(4, (i) {
              final filled = i < _pin.length;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _error
                      ? c.debit
                      : filled
                          ? c.brand
                          : c.track,
                ),
              );
            }),
          ),
          if (_error) ...[
            const SizedBox(height: 8),
            Text(
              'Code incorrect',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: c.debit,
              ),
            ),
          ],
          const SizedBox(height: 28),
          _PinPad(onKey: _onKey, onDelete: _onDelete, colors: c),
        ],
      ),
    );
  }
}

class _PinPad extends StatelessWidget {
  final ValueChanged<String> onKey;
  final VoidCallback onDelete;
  final AppColorScheme colors;

  const _PinPad({
    required this.onKey,
    required this.onDelete,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    final c = colors;
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'del'],
    ];
    return Column(
      children: keys.map((row) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: row.map((k) {
            if (k.isEmpty) return const SizedBox(width: 72, height: 60);
            if (k == 'del') {
              return _Key(
                onTap: onDelete,
                colors: c,
                child: Icon(Icons.backspace_outlined, size: 20, color: c.fgMuted),
              );
            }
            return _Key(
              onTap: () => onKey(k),
              colors: c,
              child: Text(
                k,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: c.fgStrong,
                ),
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }
}

class _Key extends StatelessWidget {
  final VoidCallback onTap;
  final Widget child;
  final AppColorScheme colors;

  const _Key({required this.onTap, required this.child, required this.colors});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        height: 60,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: colors.sunken,
          borderRadius: BorderRadius.circular(14),
        ),
        margin: const EdgeInsets.only(bottom: 10),
        child: child,
      ),
    );
  }
}
