import 'package:material_ui/material_ui.dart';

import 'cleo_colors.dart';

/// Tokens the Material [ColorScheme]/[TextTheme] have no slot for: spacing,
/// radius, warm-tinted shadows, the reserved foil palette, and motion
/// curves. Access via `Theme.of(context).extension<CleoTokens>()`.
/// Source of truth: docs/design/storybook/assets/css/tokens.css
class CleoTokens extends ThemeExtension<CleoTokens> {
  const CleoTokens({
    required this.space1,
    required this.space2,
    required this.space3,
    required this.space4,
    required this.space5,
    required this.space6,
    required this.space7,
    required this.space8,
    required this.space10,
    required this.space12,
    required this.space16,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusPill,
    required this.shadowSm,
    required this.shadowMd,
    required this.shadowLg,
    required this.shadowFoil,
    required this.foilBlack,
    required this.foilBlackSoft,
    required this.foilGold100,
    required this.foilGold300,
    required this.foilGold500,
    required this.foilGold700,
    required this.foilGradient,
    required this.easeOut,
    required this.easeSoft,
    required this.durFast,
    required this.durBase,
    required this.durSlow,
    required this.displayItalic,
  });

  factory CleoTokens.light() {
    // Warm-brown tinted shadows (never pure black) — matches
    // --shadow-sm/md/lg/foil in tokens.css.
    return CleoTokens(
      space1: 4,
      space2: 8,
      space3: 12,
      space4: 16,
      space5: 20,
      space6: 24,
      space7: 28,
      space8: 32,
      space10: 40,
      space12: 48,
      space16: 64,
      radiusSm: 10,
      radiusMd: 16,
      radiusLg: 24,
      radiusPill: 999,
      shadowSm: const [
        BoxShadow(
          color: Color(0x143A2A1A),
          offset: Offset(0, 1),
          blurRadius: 2,
        ),
        BoxShadow(
          color: Color(0x0D3A2A1A),
          offset: Offset(0, 1),
          blurRadius: 1,
        ),
      ],
      shadowMd: const [
        BoxShadow(
          color: Color(0x1A3A2A1A),
          offset: Offset(0, 6),
          blurRadius: 16,
        ),
        BoxShadow(
          color: Color(0x0F3A2A1A),
          offset: Offset(0, 2),
          blurRadius: 6,
        ),
      ],
      shadowLg: const [
        BoxShadow(
          color: Color(0x293A2A1A),
          offset: Offset(0, 16),
          blurRadius: 40,
        ),
        BoxShadow(
          color: Color(0x143A2A1A),
          offset: Offset(0, 6),
          blurRadius: 12,
        ),
      ],
      shadowFoil: const [
        BoxShadow(
          color: Color(0x731A1611),
          offset: Offset(0, 20),
          blurRadius: 48,
        ),
        BoxShadow(
          color: Color(0x40CC9C3F),
          offset: Offset(0, 4),
          blurRadius: 14,
        ),
      ],
      foilBlack: CleoColors.foilBlack,
      foilBlackSoft: CleoColors.foilBlackSoft,
      foilGold100: CleoColors.foilGold100,
      foilGold300: CleoColors.foilGold300,
      foilGold500: CleoColors.foilGold500,
      foilGold700: CleoColors.foilGold700,
      // Approximates the CSS 115deg 7-stop foil sweep.
      foilGradient: const LinearGradient(
        begin: Alignment(-1, -0.35),
        end: Alignment(1, 0.35),
        colors: [
          CleoColors.foilGold700,
          CleoColors.foilGold300,
          CleoColors.foilGold100,
          CleoColors.foilGold300,
          CleoColors.foilGold700,
          CleoColors.foilGold300,
          CleoColors.foilGold100,
        ],
        stops: [0.0, 0.22, 0.38, 0.52, 0.70, 0.88, 1.0],
      ),
      // Matches cubic-bezier(0.16,1,0.3,1) / cubic-bezier(0.34,1.56,0.64,1).
      easeOut: const Cubic(0.16, 1, 0.3, 1),
      easeSoft: const Cubic(0.34, 1.56, 0.64, 1),
      durFast: const Duration(milliseconds: 150),
      durBase: const Duration(milliseconds: 240),
      durSlow: const Duration(milliseconds: 420),
      displayItalic: const TextStyle(
        fontFamily: 'packages/cleo_ui_kit/Fraunces',
        fontSize: 34,
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.italic,
        color: CleoColors.textPrimary,
      ),
    );
  }

  final double space1, space2, space3, space4, space5, space6, space7, space8;
  final double space10, space12, space16;

  final double radiusSm, radiusMd, radiusLg, radiusPill;

  final List<BoxShadow> shadowSm, shadowMd, shadowLg, shadowFoil;

  /// Reserved for the membership card / reward-unlock moments only —
  /// never for standard buttons, app bars, or nav.
  final Color foilBlack,
      foilBlackSoft,
      foilGold100,
      foilGold300,
      foilGold500,
      foilGold700;
  final Gradient foilGradient;

  final Curve easeOut, easeSoft;
  final Duration durFast, durBase, durSlow;

  /// The "2xl italic" display accent (e.g. "2,450 points waiting") — not a
  /// standard [TextTheme] slot, used sparingly for one emphasis moment.
  final TextStyle displayItalic;

  @override
  CleoTokens copyWith({
    double? space1,
    double? space2,
    double? space3,
    double? space4,
    double? space5,
    double? space6,
    double? space7,
    double? space8,
    double? space10,
    double? space12,
    double? space16,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
    List<BoxShadow>? shadowSm,
    List<BoxShadow>? shadowMd,
    List<BoxShadow>? shadowLg,
    List<BoxShadow>? shadowFoil,
    Color? foilBlack,
    Color? foilBlackSoft,
    Color? foilGold100,
    Color? foilGold300,
    Color? foilGold500,
    Color? foilGold700,
    Gradient? foilGradient,
    Curve? easeOut,
    Curve? easeSoft,
    Duration? durFast,
    Duration? durBase,
    Duration? durSlow,
    TextStyle? displayItalic,
  }) {
    return CleoTokens(
      space1: space1 ?? this.space1,
      space2: space2 ?? this.space2,
      space3: space3 ?? this.space3,
      space4: space4 ?? this.space4,
      space5: space5 ?? this.space5,
      space6: space6 ?? this.space6,
      space7: space7 ?? this.space7,
      space8: space8 ?? this.space8,
      space10: space10 ?? this.space10,
      space12: space12 ?? this.space12,
      space16: space16 ?? this.space16,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusPill: radiusPill ?? this.radiusPill,
      shadowSm: shadowSm ?? this.shadowSm,
      shadowMd: shadowMd ?? this.shadowMd,
      shadowLg: shadowLg ?? this.shadowLg,
      shadowFoil: shadowFoil ?? this.shadowFoil,
      foilBlack: foilBlack ?? this.foilBlack,
      foilBlackSoft: foilBlackSoft ?? this.foilBlackSoft,
      foilGold100: foilGold100 ?? this.foilGold100,
      foilGold300: foilGold300 ?? this.foilGold300,
      foilGold500: foilGold500 ?? this.foilGold500,
      foilGold700: foilGold700 ?? this.foilGold700,
      foilGradient: foilGradient ?? this.foilGradient,
      easeOut: easeOut ?? this.easeOut,
      easeSoft: easeSoft ?? this.easeSoft,
      durFast: durFast ?? this.durFast,
      durBase: durBase ?? this.durBase,
      durSlow: durSlow ?? this.durSlow,
      displayItalic: displayItalic ?? this.displayItalic,
    );
  }

  @override
  CleoTokens lerp(ThemeExtension<CleoTokens>? other, double t) {
    if (other is! CleoTokens) return this;
    return CleoTokens(
      space1: lerpDouble(space1, other.space1, t),
      space2: lerpDouble(space2, other.space2, t),
      space3: lerpDouble(space3, other.space3, t),
      space4: lerpDouble(space4, other.space4, t),
      space5: lerpDouble(space5, other.space5, t),
      space6: lerpDouble(space6, other.space6, t),
      space7: lerpDouble(space7, other.space7, t),
      space8: lerpDouble(space8, other.space8, t),
      space10: lerpDouble(space10, other.space10, t),
      space12: lerpDouble(space12, other.space12, t),
      space16: lerpDouble(space16, other.space16, t),
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t),
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t),
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t),
      radiusPill: lerpDouble(radiusPill, other.radiusPill, t),
      shadowSm: BoxShadow.lerpList(shadowSm, other.shadowSm, t) ?? shadowSm,
      shadowMd: BoxShadow.lerpList(shadowMd, other.shadowMd, t) ?? shadowMd,
      shadowLg: BoxShadow.lerpList(shadowLg, other.shadowLg, t) ?? shadowLg,
      shadowFoil:
          BoxShadow.lerpList(shadowFoil, other.shadowFoil, t) ?? shadowFoil,
      foilBlack: Color.lerp(foilBlack, other.foilBlack, t) ?? foilBlack,
      foilBlackSoft:
          Color.lerp(foilBlackSoft, other.foilBlackSoft, t) ?? foilBlackSoft,
      foilGold100: Color.lerp(foilGold100, other.foilGold100, t) ?? foilGold100,
      foilGold300: Color.lerp(foilGold300, other.foilGold300, t) ?? foilGold300,
      foilGold500: Color.lerp(foilGold500, other.foilGold500, t) ?? foilGold500,
      foilGold700: Color.lerp(foilGold700, other.foilGold700, t) ?? foilGold700,
      foilGradient:
          Gradient.lerp(foilGradient, other.foilGradient, t) ?? foilGradient,
      easeOut: t < 0.5 ? easeOut : other.easeOut,
      easeSoft: t < 0.5 ? easeSoft : other.easeSoft,
      durFast: t < 0.5 ? durFast : other.durFast,
      durBase: t < 0.5 ? durBase : other.durBase,
      durSlow: t < 0.5 ? durSlow : other.durSlow,
      displayItalic:
          TextStyle.lerp(displayItalic, other.displayItalic, t) ??
          displayItalic,
    );
  }

  static double lerpDouble(double a, double b, double t) => a + (b - a) * t;
}
