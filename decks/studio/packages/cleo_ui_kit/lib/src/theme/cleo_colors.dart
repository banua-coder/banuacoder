import 'package:material_ui/material_ui.dart';

/// Raw brand palette extracted from `cleomembership_1.8.apk` and extended
/// into full scales. Source of truth: docs/design/storybook/assets/css/tokens.css
abstract final class CleoColors {
  // Honey — primary (extracted from the app icon's md_theme_primary)
  static const honey50 = Color(0xFFFFFDF9);
  static const honey100 = Color(0xFFFFF8F1);
  static const honey200 = Color(0xFFFFE2BF);
  static const honey300 = Color(0xFFF0C98F);
  static const honey400 = Color(0xFFE2A760);
  static const honey500 = Color(0xFFCF8F43);
  static const honey600 = Color(0xFFB3762F);
  static const honey700 = Color(0xFF8F5D23);

  // Rust — secondary (extracted from the app icon's md_theme_secondary)
  static const rust300 = Color(0xFFD9662B);
  static const rust400 = Color(0xFFC2530F);
  static const rust500 = Color(0xFFA94000);
  static const rust600 = Color(0xFF8A3400);
  static const rust700 = Color(0xFF6B2800);

  // Sage — tertiary, pulled from the mascot's cushion illustration
  static const sage200 = Color(0xFFECF2C4);
  static const sage300 = Color(0xFFE0E6A1);
  static const sage400 = Color(0xFFC3CF72);
  static const sage500 = Color(0xFF9FAE52);
  static const sage600 = Color(0xFF7C8A3B);

  // Ink — neutrals/text (ink800 is the extracted md_theme_onBackground)
  static const ink900 = Color(0xFF241A10);
  static const ink800 = Color(0xFF3A2A1A);
  static const ink700 = Color(0xFF5A4632);
  static const ink600 = Color(0xFF7A6650);
  static const ink500 = Color(0xFF9C8A76);
  static const ink300 = Color(0xFFD8CDBF);
  static const ink200 = Color(0xFFECE3D7);
  static const ink100 = Color(0xFFF6F0E7);

  // Foil — reserved for the membership card / reward moments only
  static const foilBlack = Color(0xFF1A1611);
  static const foilBlackSoft = Color(0xFF262019);
  static const foilGold100 = Color(0xFFF7E7B8);
  static const foilGold300 = Color(0xFFE8C876);
  static const foilGold500 = Color(0xFFCC9C3F);
  static const foilGold700 = Color(0xFF8F6A1F);

  // Semantic
  static const bg = honey100;
  static const bgElevated = Color(0xFFFFFFFF);
  static const bgSunken = ink100;
  static const textPrimary = ink800;
  static const textMuted = ink600;
  static const textFaint = ink500;
  static const border = ink300;
  static const borderSoft = ink200;
  static const success = Color(0xFF4F7942);
  static const danger = Color(0xFFB3261E);
  static const dangerBg = Color(0xFFFBEAEA);
}
