import 'package:flutter/material.dart';

/// Type scale from the PRIME design system page:
/// Space Grotesk for display, Plus Jakarta Sans for UI text,
/// JetBrains Mono for prices, counts and small technical labels.
class AppText {
  const AppText._();

  static const String displayFamily = 'SpaceGrotesk';
  static const String bodyFamily = 'PlusJakartaSans';
  static const String monoFamily = 'JetBrainsMono';

  static const TextStyle displayXl = TextStyle(
    fontFamily: displayFamily,
    fontSize: 32,
    height: 36 / 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
  );

  static const TextStyle displayLg = TextStyle(
    fontFamily: displayFamily,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );

  static const TextStyle displayMd = TextStyle(
    fontFamily: displayFamily,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.2,
  );

  static const TextStyle title = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle titleSm = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle body = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle bodySm = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 12.5,
    height: 18 / 12.5,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle label = TextStyle(
    fontFamily: bodyFamily,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.9,
  );

  static const TextStyle mono = TextStyle(
    fontFamily: monoFamily,
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  static const TextStyle monoSm = TextStyle(
    fontFamily: monoFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.1,
  );

  static const TextStyle monoLabel = TextStyle(
    fontFamily: monoFamily,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.8,
  );
}
