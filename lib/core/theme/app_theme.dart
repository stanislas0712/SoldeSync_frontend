import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

export 'app_colors.dart';

class AppTheme {
  static ThemeData light() => _build(Brightness.light, AppColorScheme.light);
  static ThemeData dark() => _build(Brightness.dark, AppColorScheme.dark);

  static ThemeData _build(Brightness brightness, AppColorScheme c) {
    final base = brightness == Brightness.light
        ? ThemeData.light(useMaterial3: true)
        : ThemeData.dark(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: c.canvas,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.brand,
        onPrimary: c.brandFg,
        secondary: c.accent,
        onSecondary: c.brandFg,
        error: c.debit,
        onError: Colors.white,
        surface: c.surface,
        onSurface: c.fg,
      ),
      textTheme: _buildTextTheme(c),
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 0),
      extensions: [c],
    );
  }

  static TextTheme _buildTextTheme(AppColorScheme c) {
    final publicSans = GoogleFonts.publicSans;
    return TextTheme(
      displayLarge: publicSans(color: c.fgStrong, fontWeight: FontWeight.w600),
      displayMedium: publicSans(color: c.fgStrong, fontWeight: FontWeight.w600),
      headlineLarge: publicSans(color: c.fgStrong, fontWeight: FontWeight.w700),
      headlineMedium: publicSans(color: c.fgStrong, fontWeight: FontWeight.w600),
      headlineSmall: publicSans(color: c.fgStrong, fontWeight: FontWeight.w600),
      titleLarge: publicSans(color: c.fg, fontWeight: FontWeight.w600),
      titleMedium: publicSans(color: c.fg, fontWeight: FontWeight.w600),
      titleSmall: publicSans(color: c.fg, fontWeight: FontWeight.w600),
      bodyLarge: publicSans(color: c.fg),
      bodyMedium: publicSans(color: c.fg),
      bodySmall: publicSans(color: c.fgMuted),
      labelLarge: publicSans(color: c.fg, fontWeight: FontWeight.w600),
      labelMedium: publicSans(color: c.fgMuted, fontWeight: FontWeight.w600),
      labelSmall: publicSans(color: c.fgSubtle, fontWeight: FontWeight.w600),
    );
  }
}

// Make AppColorScheme a ThemeExtension so we can access it from context
class AppColorScheme extends ThemeExtension<AppColorScheme> {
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

  @override
  AppColorScheme copyWith({
    Color? canvas,
    Color? surface,
    Color? sunken,
    Color? fg,
    Color? fgStrong,
    Color? fgMuted,
    Color? fgSubtle,
    Color? border,
    Color? borderStrong,
    Color? brand,
    Color? brandFg,
    Color? accent,
    Color? accentStrong,
    Color? accentSoft,
    Color? credit,
    Color? creditSoft,
    Color? debit,
    Color? debitSoft,
    Color? warn,
    Color? warnSoft,
    Color? warnStrong,
    Color? heroBg,
    Color? heroFg,
    Color? heroSub,
    Color? heroAmount,
    Color? navBg,
    Color? navActive,
    Color? navIdle,
    Color? autoBg,
    Color? autoFg,
    Color? smsBg,
    Color? smsFg,
    Color? track,
    Color? lockBg,
    Color? lockFg,
    Color? lockSub,
  }) =>
      AppColorScheme(
        canvas: canvas ?? this.canvas,
        surface: surface ?? this.surface,
        sunken: sunken ?? this.sunken,
        fg: fg ?? this.fg,
        fgStrong: fgStrong ?? this.fgStrong,
        fgMuted: fgMuted ?? this.fgMuted,
        fgSubtle: fgSubtle ?? this.fgSubtle,
        border: border ?? this.border,
        borderStrong: borderStrong ?? this.borderStrong,
        brand: brand ?? this.brand,
        brandFg: brandFg ?? this.brandFg,
        accent: accent ?? this.accent,
        accentStrong: accentStrong ?? this.accentStrong,
        accentSoft: accentSoft ?? this.accentSoft,
        credit: credit ?? this.credit,
        creditSoft: creditSoft ?? this.creditSoft,
        debit: debit ?? this.debit,
        debitSoft: debitSoft ?? this.debitSoft,
        warn: warn ?? this.warn,
        warnSoft: warnSoft ?? this.warnSoft,
        warnStrong: warnStrong ?? this.warnStrong,
        heroBg: heroBg ?? this.heroBg,
        heroFg: heroFg ?? this.heroFg,
        heroSub: heroSub ?? this.heroSub,
        heroAmount: heroAmount ?? this.heroAmount,
        navBg: navBg ?? this.navBg,
        navActive: navActive ?? this.navActive,
        navIdle: navIdle ?? this.navIdle,
        autoBg: autoBg ?? this.autoBg,
        autoFg: autoFg ?? this.autoFg,
        smsBg: smsBg ?? this.smsBg,
        smsFg: smsFg ?? this.smsFg,
        track: track ?? this.track,
        lockBg: lockBg ?? this.lockBg,
        lockFg: lockFg ?? this.lockFg,
        lockSub: lockSub ?? this.lockSub,
      );

  @override
  AppColorScheme lerp(AppColorScheme? other, double t) {
    if (other == null) return this;
    return AppColorScheme(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      sunken: Color.lerp(sunken, other.sunken, t)!,
      fg: Color.lerp(fg, other.fg, t)!,
      fgStrong: Color.lerp(fgStrong, other.fgStrong, t)!,
      fgMuted: Color.lerp(fgMuted, other.fgMuted, t)!,
      fgSubtle: Color.lerp(fgSubtle, other.fgSubtle, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      brandFg: Color.lerp(brandFg, other.brandFg, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentStrong: Color.lerp(accentStrong, other.accentStrong, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      credit: Color.lerp(credit, other.credit, t)!,
      creditSoft: Color.lerp(creditSoft, other.creditSoft, t)!,
      debit: Color.lerp(debit, other.debit, t)!,
      debitSoft: Color.lerp(debitSoft, other.debitSoft, t)!,
      warn: Color.lerp(warn, other.warn, t)!,
      warnSoft: Color.lerp(warnSoft, other.warnSoft, t)!,
      warnStrong: Color.lerp(warnStrong, other.warnStrong, t)!,
      heroBg: Color.lerp(heroBg, other.heroBg, t)!,
      heroFg: Color.lerp(heroFg, other.heroFg, t)!,
      heroSub: Color.lerp(heroSub, other.heroSub, t)!,
      heroAmount: Color.lerp(heroAmount, other.heroAmount, t)!,
      navBg: Color.lerp(navBg, other.navBg, t)!,
      navActive: Color.lerp(navActive, other.navActive, t)!,
      navIdle: Color.lerp(navIdle, other.navIdle, t)!,
      autoBg: Color.lerp(autoBg, other.autoBg, t)!,
      autoFg: Color.lerp(autoFg, other.autoFg, t)!,
      smsBg: Color.lerp(smsBg, other.smsBg, t)!,
      smsFg: Color.lerp(smsFg, other.smsFg, t)!,
      track: Color.lerp(track, other.track, t)!,
      lockBg: Color.lerp(lockBg, other.lockBg, t)!,
      lockFg: Color.lerp(lockFg, other.lockFg, t)!,
      lockSub: Color.lerp(lockSub, other.lockSub, t)!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppColorScheme get colors =>
      Theme.of(this).extension<AppColorScheme>() ?? AppColorScheme.light;

  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}
