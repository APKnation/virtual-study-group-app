import 'package:flutter/material.dart';

import 'tokens.dart';

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: Tw.blue700).copyWith(
    primary: Tw.blue700,
    onPrimary: Tw.white,
    secondary: Tw.slate700,
    surface: Tw.white,
    onSurface: Tw.slate900,
    outline: Tw.slate200,
    error: Tw.red700,
  );
  final shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(Tw.rounded),
  );
  OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(Tw.rounded),
    borderSide: BorderSide(color: c, width: w),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: Tw.slate50,
    dividerTheme: const DividerThemeData(color: Tw.slate200, space: 1),
    appBarTheme: const AppBarTheme(
      backgroundColor: Tw.blue700,
      foregroundColor: Tw.white,
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(Tw.roundedXl),
        ),
      ),
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: Tw.white,
      unselectedLabelColor: Tw.blue100,
      indicatorColor: Tw.white,
      dividerColor: Colors.transparent,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: shape,
        minimumSize: const Size(64, 44),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        shape: shape,
        minimumSize: const Size(64, 44),
        side: const BorderSide(color: Tw.slate200),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Tw.white,
      border: border(Tw.slate100),
      enabledBorder: border(Tw.slate100),
      focusedBorder: border(Tw.blue600, 2),
    ),
    chipTheme: ChipThemeData(
      shape: shape,
      side: const BorderSide(color: Tw.slate200),
      backgroundColor: Tw.white,
      selectedColor: Tw.blue100,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      backgroundColor: Tw.white,
      indicatorColor: Tw.blue50,
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}
