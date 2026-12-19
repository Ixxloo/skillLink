import 'package:flutter/material.dart';

class _AppPalette {
  final Color primary;
  final Color secondary;
  final Color background;
  final Color text;
  final Color accent;
  final Color card;
  final Color header;
  final Color onHeader;

  const _AppPalette({
    required this.primary,
    required this.secondary,
    required this.background,
    required this.text,
    required this.accent,
    required this.card,
    required this.header,
    required this.onHeader,
  });
}

class AppColors {
  static const _AppPalette _light = _AppPalette(
    primary: Color(0xFF5A6570),
    secondary: Color(0xFFEFE4DD),
    background: Color(0xFFF8F6F5),
    text: Color(0xFF474E56),
    accent: Color(0xFF8E8580),
    card: Color(0xFFFFFFFF),
    header: Color(0xFF474E56),
    onHeader: Color(0xFFFFFFFF),
  );

  static const _AppPalette _dark = _AppPalette(
    primary: Color(0xFF6E8395),
    secondary: Color(0xFF2B343C),
    background: Color(0xFF14181C),
    text: Color(0xFFE7E3DF),
    accent: Color(0xFFA79E99),
    card: Color(0xFF1F262D),
    header: Color(0xFF0D1114),
    onHeader: Color(0xFFF2EFEC),
  );

  static _AppPalette _palette = _light;

  static bool get isDark => identical(_palette, _dark);

  static void applyMode({required bool isDark}) {
    _palette = isDark ? _dark : _light;
  }

  static Color get primary => _palette.primary;
  static Color get secondary => _palette.secondary;
  static Color get background => _palette.background;
  static Color get text => _palette.text;
  static Color get accent => _palette.accent;
  static Color get card => _palette.card;
  static Color get header => _palette.header;
  static Color get onHeader => _palette.onHeader;
}
