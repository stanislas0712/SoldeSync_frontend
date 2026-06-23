import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import '../../core/theme/app_theme.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen>
    with SingleTickerProviderStateMixin {
  String _pin = '';
  bool _error = false;
  late AnimationController _shakeCtrl;
  late Animation<double> _shakeAnim;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shakeAnim = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeCtrl, curve: Curves.elasticIn),
    );
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    super.dispose();
  }

  void _onKey(String digit) {
    if (_pin.length >= 4) return;
    setState(() {
      _pin += digit;
      _error = false;
    });
    if (_pin.length == 4) {
      Future.delayed(const Duration(milliseconds: 80), _validate);
    }
  }

  void _onDelete() {
    if (_pin.isEmpty) return;
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  void _validate() {
    if (_pin == '1234') {
      context.read<AppProvider>().unlock();
    } else {
      _shakeCtrl.forward(from: 0);
      setState(() {
        _error = true;
        _pin = '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<AppProvider>().isDark;
    final c = isDark ? AppColorScheme.dark : AppColorScheme.light;

    return Scaffold(
      backgroundColor: c.lockBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const Spacer(flex: 2),
              _buildHeader(c),
              const Spacer(),
              _buildDots(c),
              const SizedBox(height: 32),
              _buildPad(c),
              const Spacer(flex: 2),
              _buildForgot(c),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(AppColorScheme c) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: c.brand.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Icon(Icons.lock_rounded, color: c.lockFg, size: 28),
        ),
        const SizedBox(height: 18),
        Text(
          'SoldeSync',
          style: GoogleFonts.newsreader(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: c.lockFg,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _error ? 'Code incorrect — réessayez' : 'Entrez votre code PIN',
          style: TextStyle(
            fontSize: 14,
            color: _error ? c.debit : c.lockSub,
          ),
        ),
      ],
    );
  }

  Widget _buildDots(AppColorScheme c) {
    return AnimatedBuilder(
      animation: _shakeAnim,
      builder: (_, child) {
        final shake = _error
            ? Offset((_shakeAnim.value * 8) * ((_shakeAnim.value * 10).round().isEven ? 1 : -1), 0)
            : Offset.zero;
        return Transform.translate(offset: shake, child: child);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(4, (i) {
          final filled = i < _pin.length;
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _error
                  ? c.debit
                  : filled
                      ? c.lockFg
                      : c.lockSub.withValues(alpha: 0.35),
              border: Border.all(
                color: filled || _error ? Colors.transparent : c.lockSub.withValues(alpha: 0.5),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPad(AppColorScheme c) {
    final rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '⌫'],
    ];
    return Column(
      children: rows.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: row.map((k) {
              if (k.isEmpty) return const SizedBox(width: 72, height: 62);
              final isDel = k == '⌫';
              return _LockKey(
                label: k,
                isDel: isDel,
                color: c,
                onTap: isDel ? _onDelete : () => _onKey(k),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildForgot(AppColorScheme c) {
    return TextButton(
      onPressed: () {},
      child: Text(
        'Code oublié ?',
        style: TextStyle(
          fontSize: 13,
          color: c.lockSub,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _LockKey extends StatefulWidget {
  final String label;
  final bool isDel;
  final AppColorScheme color;
  final VoidCallback onTap;

  const _LockKey({
    required this.label,
    required this.isDel,
    required this.color,
    required this.onTap,
  });

  @override
  State<_LockKey> createState() => _LockKeyState();
}

class _LockKeyState extends State<_LockKey> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.color;
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        width: 72,
        height: 62,
        decoration: BoxDecoration(
          color: _pressed
              ? c.lockFg.withValues(alpha: 0.2)
              : c.lockFg.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.center,
        child: widget.isDel
            ? Icon(Icons.backspace_outlined, color: c.lockFg, size: 20)
            : Text(
                widget.label,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: c.lockFg,
                ),
              ),
      ),
    );
  }
}
