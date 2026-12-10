import 'package:flutter/material.dart';

/// Design tokens read from the PRIME Figma design system page.
///
/// Colours are the literal values used in the design file:
/// primary #1B43B8, light background #F6F7F9, surfaces #FFFFFF / #EFF1F4 /
/// #ECEEF2, dark background #0B0D12 with #1B1F2A containers.
@immutable
class Palette {
  const Palette({
    required this.brightness,
    required this.background,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.outline,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.inverseSurface,
    required this.onInverseSurface,
    required this.gold,
    required this.success,
    required this.danger,
    required this.dangerContainer,
  });

  final Brightness brightness;
  final Color background;
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color outline;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color inverseSurface;
  final Color onInverseSurface;
  final Color gold;
  final Color success;
  final Color danger;
  final Color dangerContainer;

  bool get isDark => brightness == Brightness.dark;

  static const Palette light = Palette(
    brightness: Brightness.light,
    background: Color(0xFFF6F7F9),
    surface: Color(0xFFFFFFFF),
    surfaceContainer: Color(0xFFEFF1F4),
    surfaceContainerHigh: Color(0xFFECEEF2),
    outline: Color(0xFFE2E6EE),
    textPrimary: Color(0xFF10131A),
    textSecondary: Color(0xFF5C6577),
    textMuted: Color(0xFF8A92A3),
    primary: Color(0xFF1B43B8),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFE4EAFA),
    onPrimaryContainer: Color(0xFF1B43B8),
    inverseSurface: Color(0xFF111318),
    onInverseSurface: Color(0xFFF6F7F9),
    gold: Color(0xFFE0A32E),
    success: Color(0xFF1F9D6B),
    danger: Color(0xFFD0453F),
    dangerContainer: Color(0xFFFBEAEA),
  );

  static const Palette dark = Palette(
    brightness: Brightness.dark,
    background: Color(0xFF0B0D12),
    surface: Color(0xFF14171F),
    surfaceContainer: Color(0xFF1B1F2A),
    surfaceContainerHigh: Color(0xFF222834),
    outline: Color(0xFF262C39),
    textPrimary: Color(0xFFF4F6FA),
    textSecondary: Color(0xFF9BA3B4),
    textMuted: Color(0xFF6C7486),
    primary: Color(0xFF3E63E8),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFF1B2340),
    onPrimaryContainer: Color(0xFFB9C7FF),
    inverseSurface: Color(0xFFF6F7F9),
    onInverseSurface: Color(0xFF111318),
    gold: Color(0xFFE9B44C),
    success: Color(0xFF3ECF9A),
    danger: Color(0xFFE06A63),
    dangerContainer: Color(0xFF2A1A1A),
  );
}

extension PaletteContext on BuildContext {
  Palette get palette =>
      Theme.of(this).brightness == Brightness.dark ? Palette.dark : Palette.light;
}
