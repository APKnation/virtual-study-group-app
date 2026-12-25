import 'package:flutter/material.dart';

/// Design tokens zenye majina na vipimo vya Tailwind CSS.
abstract final class Tw {
  // Rangi: blue (primary), slate (neutral), amber (accent moja).
  static const blue50 = Color(0xFFEFF6FF);
  static const blue100 = Color(0xFFDBEAFE);
  static const blue600 = Color(0xFF2563EB);
  static const blue700 = Color(0xFF1D4ED8);
  static const blue900 = Color(0xFF1E3A8A);
  static const slate50 = Color(0xFFF8FAFC);
  static const slate100 = Color(0xFFF1F5F9);
  static const slate200 = Color(0xFFE2E8F0);
  static const slate400 = Color(0xFF94A3B8);
  static const slate500 = Color(0xFF64748B);
  static const slate700 = Color(0xFF334155);
  static const slate900 = Color(0xFF0F172A);
  static const amber600 = Color(0xFFD97706);
  static const green700 = Color(0xFF15803D);
  static const red700 = Color(0xFFB91C1C);
  static const white = Color(0xFFFFFFFF);

  // Spacing (kipimo cha 4px).
  static const s1 = 4.0;
  static const s2 = 8.0;
  static const s3 = 12.0;
  static const s4 = 16.0;
  static const s6 = 24.0;
  static const s8 = 32.0;

  static const rounded = 6.0;
  static const roundedLg = 8.0;

  // Breakpoints.
  static const md = 768.0;
  static const lg = 1024.0;
}

/// Heshimu mpangilio wa mtumiaji wa kupunguza animations.
Duration motion(BuildContext context, [int ms = 200]) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : Duration(milliseconds: ms);
