import 'package:flutter/material.dart';

abstract class AppColors {
  // Light
  static const lCanvas = Color(0xFFF7F5F0);
  static const lSurface = Color(0xFFFEFEFC);
  static const lSunken = Color(0xFFF2F0EA);
  static const lFg = Color(0xFF2E3648);
  static const lFgStrong = Color(0xFF1A2030);
  static const lFgMuted = Color(0xFF5E677E);
  static const lFgSubtle = Color(0xFF828AA0);
  static const lBorder = Color(0xFFE6E3DB);
  static const lBorderStrong = Color(0xFFD4D1C7);
  static const lBrand = Color(0xFF1A2740);
  static const lBrandFg = Color(0xFFFDFCFA);
  static const lAccent = Color(0xFFC07818);
  static const lAccentStrong = Color(0xFF9E6010);
  static const lAccentSoft = Color(0xFFF4E8D0);
  static const lCredit = Color(0xFF26784A);
  static const lCreditSoft = Color(0xFFE2F4EC);
  static const lDebit = Color(0xFFBF3C10);
  static const lDebitSoft = Color(0xFFFAE6DE);
  static const lWarn = Color(0xFFAA7200);
  static const lWarnSoft = Color(0xFFF5EDD0);
  static const lWarnStrong = Color(0xFF8A5C00);
  static const lHeroBg = Color(0xFF1A2740);
  static const lHeroFg = Color(0xFFFDFCFA);
  static const lHeroSub = Color(0xFF7EA8C4);
  static const lHeroAmount = Color(0xFFD49010);
  static const lNavBg = Color(0xFFFEFEFC);
  static const lNavActive = Color(0xFF9E6010);
  static const lNavIdle = Color(0xFF828AA0);
  static const lAutoBg = Color(0xFFCCEEDE);
  static const lAutoFg = Color(0xFF186040);
  static const lSmsBg = Color(0xFFEBE6DE);
  static const lSmsFg = Color(0xFF5E677E);
  static const lTrack = Color(0xFFE6E3DB);
  static const lLockBg = Color(0xFF182238);
  static const lLockFg = Color(0xFFF8F8F6);
  static const lLockSub = Color(0xFF72A0BC);

  // Dark
  static const dCanvas = Color(0xFF181E2C);
  static const dSurface = Color(0xFF202838);
  static const dSunken = Color(0xFF1C2232);
  static const dFg = Color(0xFFEBE7E0);
  static const dFgStrong = Color(0xFFFDFCFA);
  static const dFgMuted = Color(0xFF9AAABF);
  static const dFgSubtle = Color(0xFF727E9C);
  static const dBorder = Color(0xFF2C3A50);
  static const dBorderStrong = Color(0xFF3A4C66);
  static const dBrand = Color(0xFF5888BE);
  static const dBrandFg = Color(0xFF111828);
  static const dAccent = Color(0xFFD09A28);
  static const dAccentStrong = Color(0xFFB87E12);
  static const dAccentSoft = Color(0xFF3A2C0C);
  static const dCredit = Color(0xFF36D480);
  static const dCreditSoft = Color(0xFF133422);
  static const dDebit = Color(0xFFDE6E48);
  static const dDebitSoft = Color(0xFF381408);
  static const dWarn = Color(0xFFD0B028);
  static const dWarnSoft = Color(0xFF34280C);
  static const dWarnStrong = Color(0xFFD8B830);
  static const dHeroBg = Color(0xFF1E2C40);
  static const dHeroFg = Color(0xFFF8F7F4);
  static const dHeroSub = Color(0xFF7A98B4);
  static const dHeroAmount = Color(0xFFD09A28);
  static const dNavBg = Color(0xFF1C2232);
  static const dNavActive = Color(0xFFD09A28);
  static const dNavIdle = Color(0xFF6E7A98);
  static const dAutoBg = Color(0xFF133422);
  static const dAutoFg = Color(0xFF44CC78);
  static const dSmsBg = Color(0xFF242E40);
  static const dSmsFg = Color(0xFF9AAABF);
  static const dTrack = Color(0xFF263040);
  static const dLockBg = Color(0xFF0E1420);
  static const dLockFg = Color(0xFFF8F7F4);
  static const dLockSub = Color(0xFF7490AE);

  // Operator brand colors (consistent across themes)
  static const omColor = Color(0xFFF0820F);   // Orange Money
  static const moovColor = Color(0xFF1170C4); // Moov Money
  static const x1Color = Color(0xFF0E5FA8);   // 1xbet
}

class AppColorScheme {
  final Color canvas;
  final Color surface;
  final Color sunken;
  final Color fg;
  final Color fgStrong;
  final Color fgMuted;
  final Color fgSubtle;
  final Color border;
  final Color borderStrong;
  final Color brand;
  final Color brandFg;
  final Color accent;
  final Color accentStrong;
  final Color accentSoft;
  final Color credit;
  final Color creditSoft;
  final Color debit;
  final Color debitSoft;
  final Color warn;
  final Color warnSoft;
  final Color warnStrong;
  final Color heroBg;
  final Color heroFg;
  final Color heroSub;
  final Color heroAmount;
  final Color navBg;
  final Color navActive;
  final Color navIdle;
  final Color autoBg;
  final Color autoFg;
  final Color smsBg;
  final Color smsFg;
  final Color track;
  final Color lockBg;
  final Color lockFg;
  final Color lockSub;

  const AppColorScheme({
    required this.canvas,
    required this.surface,
    required this.sunken,
    required this.fg,
    required this.fgStrong,
    required this.fgMuted,
    required this.fgSubtle,
    required this.border,
    required this.borderStrong,
    required this.brand,
    required this.brandFg,
    required this.accent,
    required this.accentStrong,
    required this.accentSoft,
    required this.credit,
    required this.creditSoft,
    required this.debit,
    required this.debitSoft,
    required this.warn,
    required this.warnSoft,
    required this.warnStrong,
    required this.heroBg,
    required this.heroFg,
    required this.heroSub,
    required this.heroAmount,
    required this.navBg,
    required this.navActive,
    required this.navIdle,
    required this.autoBg,
    required this.autoFg,
    required this.smsBg,
    required this.smsFg,
    required this.track,
    required this.lockBg,
    required this.lockFg,
    required this.lockSub,
  });

  static const light = AppColorScheme(
    canvas: AppColors.lCanvas,
    surface: AppColors.lSurface,
    sunken: AppColors.lSunken,
    fg: AppColors.lFg,
    fgStrong: AppColors.lFgStrong,
    fgMuted: AppColors.lFgMuted,
    fgSubtle: AppColors.lFgSubtle,
    border: AppColors.lBorder,
    borderStrong: AppColors.lBorderStrong,
    brand: AppColors.lBrand,
    brandFg: AppColors.lBrandFg,
    accent: AppColors.lAccent,
    accentStrong: AppColors.lAccentStrong,
    accentSoft: AppColors.lAccentSoft,
    credit: AppColors.lCredit,
    creditSoft: AppColors.lCreditSoft,
    debit: AppColors.lDebit,
    debitSoft: AppColors.lDebitSoft,
    warn: AppColors.lWarn,
    warnSoft: AppColors.lWarnSoft,
    warnStrong: AppColors.lWarnStrong,
    heroBg: AppColors.lHeroBg,
    heroFg: AppColors.lHeroFg,
    heroSub: AppColors.lHeroSub,
    heroAmount: AppColors.lHeroAmount,
    navBg: AppColors.lNavBg,
    navActive: AppColors.lNavActive,
    navIdle: AppColors.lNavIdle,
    autoBg: AppColors.lAutoBg,
    autoFg: AppColors.lAutoFg,
    smsBg: AppColors.lSmsBg,
    smsFg: AppColors.lSmsFg,
    track: AppColors.lTrack,
    lockBg: AppColors.lLockBg,
    lockFg: AppColors.lLockFg,
    lockSub: AppColors.lLockSub,
  );

  static const dark = AppColorScheme(
    canvas: AppColors.dCanvas,
    surface: AppColors.dSurface,
    sunken: AppColors.dSunken,
    fg: AppColors.dFg,
    fgStrong: AppColors.dFgStrong,
    fgMuted: AppColors.dFgMuted,
    fgSubtle: AppColors.dFgSubtle,
    border: AppColors.dBorder,
    borderStrong: AppColors.dBorderStrong,
    brand: AppColors.dBrand,
    brandFg: AppColors.dBrandFg,
    accent: AppColors.dAccent,
    accentStrong: AppColors.dAccentStrong,
    accentSoft: AppColors.dAccentSoft,
    credit: AppColors.dCredit,
    creditSoft: AppColors.dCreditSoft,
    debit: AppColors.dDebit,
    debitSoft: AppColors.dDebitSoft,
    warn: AppColors.dWarn,
    warnSoft: AppColors.dWarnSoft,
    warnStrong: AppColors.dWarnStrong,
    heroBg: AppColors.dHeroBg,
    heroFg: AppColors.dHeroFg,
    heroSub: AppColors.dHeroSub,
    heroAmount: AppColors.dHeroAmount,
    navBg: AppColors.dNavBg,
    navActive: AppColors.dNavActive,
    navIdle: AppColors.dNavIdle,
    autoBg: AppColors.dAutoBg,
    autoFg: AppColors.dAutoFg,
    smsBg: AppColors.dSmsBg,
    smsFg: AppColors.dSmsFg,
    track: AppColors.dTrack,
    lockBg: AppColors.dLockBg,
    lockFg: AppColors.dLockFg,
    lockSub: AppColors.dLockSub,
  );
}
