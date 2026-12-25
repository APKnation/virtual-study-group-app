import 'package:flutter/material.dart';

/// Design tokens zenye majina na vipimo vya Tailwind CSS.
abstract final class Tw {
  // Rangi: bluu-zambarau (primary), pamoja na coral, kijani na purple kwa shughuli.
  static const blue50 = Color(0xFFEEF1FF);
  static const blue100 = Color(0xFFDDE2FD);
  static const blue600 = Color(0xFF5B72EE);
  // Nyeusi kidogo ili maandishi meupe yasomeke vizuri.
  static const blue700 = Color(0xFF4A61DD);
  static const blue900 = Color(0xFF2F3E9E);
  static const coral = Color(0xFFE5687C);
  static const green = Color(0xFF22A861);
  static const purple = Color(0xFFA32CE8);
  static const slate50 = Color(0xFFF6F7FB);
  static const slate100 = Color(0xFFECEEF5);
  static const slate200 = Color(0xFFE3E6F0);
  static const slate400 = Color(0xFF9AA1B5);
  static const slate500 = Color(0xFF646B80);
  static const slate700 = Color(0xFF3A4054);
  static const slate900 = Color(0xFF1C2033);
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

  static const rounded = 12.0;
  static const roundedLg = 18.0;

  static const roundedXl = 28.0;

  /// Kivuli laini cha kadi.
  static const shadow = [
    BoxShadow(color: Color(0x14293167), blurRadius: 20, offset: Offset(0, 8)),
  ];

  // Breakpoints.
  static const md = 768.0;
  static const lg = 1024.0;
}

/// Heshimu mpangilio wa mtumiaji wa kupunguza animations.
Duration motion(BuildContext context, [int ms = 200]) =>
    MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : Duration(milliseconds: ms);
