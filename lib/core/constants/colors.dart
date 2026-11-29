// ignore_for_file: constant_identifier_names

import 'package:flutter/material.dart';

const Color SeaShell = Color(0xFFFFFAEF);
const Color Cream = Color(0xFFF8F0DC);
const Color Ivory = Color(0xFFF4DFCB);
const Color StoneWhite = Color(0xFFE3E8D4);
const Color Champagane = Color(0xFFE5D3A6);
const Color Beige = Color(0xFFDFD1B2);
const Color Rust = Color(0xFFC63922);
const Color DimGray = Color(0xFF607468);
const Color DarkTeal = Color(0xFF00564F);
const Color SplashText = Color(0xff153F36);
const Color Boxshadowcolor = Colors.black26;

// Added with the provider flow (same values as the provider branch)
const Color FederalBlue = Color(0xFF205D79);
const Color Maroon = Color(0xFF782030);
const Color NavajoWhite = Color(0xFFFFDEAD);
const Color Oak = Color(0xFF796920);

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.seaShell,
    required this.cream,
    required this.ivory,
    required this.stoneWhite,
    required this.champagane,
    required this.beige,
    required this.rust,
    required this.dimGray,
    required this.darkTeal,
    required this.splashText,
    required this.boxshadowcolor,
    required this.federalBlue,
    required this.maroon,
    required this.navajoWhite,
    required this.oak,
    required this.cancelledBg,
  });

  static const light = AppPalette(
    seaShell: SeaShell,
    cream: Cream,
    ivory: Ivory,
    stoneWhite: StoneWhite,
    champagane: Champagane,
    beige: Beige,
    rust: Rust,
    dimGray: DimGray,
    darkTeal: DarkTeal,
    splashText: SplashText,
    boxshadowcolor: Boxshadowcolor,
    federalBlue: FederalBlue,
    maroon: Maroon,
    navajoWhite: NavajoWhite,
    oak: Oak,
    cancelledBg: Color(0xFFFBE3D8),
  );

  static const dark = AppPalette(
    seaShell: Color(0xFF20332F),
    cream: Color(0xFF14221F),
    ivory: Color(0xFF263D35),
    stoneWhite: Color(0xFF2D423C),
    champagane: Color(0xFF3E514A),
    beige: Color(0xFF20332F),
    rust: Color(0xFFF16B5D),
    dimGray: Color(0xFFA9B8B3),
    darkTeal: Color(0xFFF4F0E7),
    splashText: Color(0xFFF4F0E7),
    boxshadowcolor: Colors.black54,
    federalBlue: Color(0xFF234450),
    maroon: Color(0xFF532A32),
    navajoWhite: Color(0xFFF0DDC0),
    oak: Color(0xFFD8C98A),
    cancelledBg: Color(0xFF532A32),
  );

  final Color seaShell;
  final Color cream;
  final Color ivory;
  final Color stoneWhite;
  final Color champagane;
  final Color beige;
  final Color rust;
  final Color dimGray;
  final Color darkTeal;
  final Color splashText;
  final Color boxshadowcolor;
  final Color federalBlue;
  final Color maroon;
  final Color navajoWhite;
  final Color oak;
  final Color cancelledBg;

  @override
  AppPalette copyWith({
    Color? seaShell,
    Color? cream,
    Color? ivory,
    Color? stoneWhite,
    Color? champagane,
    Color? beige,
    Color? rust,
    Color? dimGray,
    Color? darkTeal,
    Color? splashText,
    Color? boxshadowcolor,
    Color? federalBlue,
    Color? maroon,
    Color? navajoWhite,
    Color? oak,
    Color? cancelledBg,
  }) => AppPalette(
    seaShell: seaShell ?? this.seaShell,
    cream: cream ?? this.cream,
    ivory: ivory ?? this.ivory,
    stoneWhite: stoneWhite ?? this.stoneWhite,
    champagane: champagane ?? this.champagane,
    beige: beige ?? this.beige,
    rust: rust ?? this.rust,
    dimGray: dimGray ?? this.dimGray,
    darkTeal: darkTeal ?? this.darkTeal,
    splashText: splashText ?? this.splashText,
    boxshadowcolor: boxshadowcolor ?? this.boxshadowcolor,
    federalBlue: federalBlue ?? this.federalBlue,
    maroon: maroon ?? this.maroon,
    navajoWhite: navajoWhite ?? this.navajoWhite,
    oak: oak ?? this.oak,
    cancelledBg: cancelledBg ?? this.cancelledBg,
  );

  @override
  AppPalette lerp(covariant AppPalette? other, double t) {
    if (other == null) return this;
    return AppPalette(
      seaShell: Color.lerp(seaShell, other.seaShell, t)!,
      cream: Color.lerp(cream, other.cream, t)!,
      ivory: Color.lerp(ivory, other.ivory, t)!,
      stoneWhite: Color.lerp(stoneWhite, other.stoneWhite, t)!,
      champagane: Color.lerp(champagane, other.champagane, t)!,
      beige: Color.lerp(beige, other.beige, t)!,
      rust: Color.lerp(rust, other.rust, t)!,
      dimGray: Color.lerp(dimGray, other.dimGray, t)!,
      darkTeal: Color.lerp(darkTeal, other.darkTeal, t)!,
      splashText: Color.lerp(splashText, other.splashText, t)!,
      boxshadowcolor: Color.lerp(boxshadowcolor, other.boxshadowcolor, t)!,
      federalBlue: Color.lerp(federalBlue, other.federalBlue, t)!,
      maroon: Color.lerp(maroon, other.maroon, t)!,
      navajoWhite: Color.lerp(navajoWhite, other.navajoWhite, t)!,
      oak: Color.lerp(oak, other.oak, t)!,
      cancelledBg: Color.lerp(cancelledBg, other.cancelledBg, t)!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get appPalette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.light;
}
