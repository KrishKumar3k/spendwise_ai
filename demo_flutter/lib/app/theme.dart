// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const paper = Color(0xFFF3EFE5);
  static const paperDeep = Color(0xFFE9E2D2);
  static const ink = Color(0xFF191712);
  static const inkSoft = Color(0xFF5E584D);
  static const line = Color(0xFFD6CDBB);
  static const acid = Color(0xFFC8F169);
  static const coral = Color(0xFFFF6B4A);
  static const blue = Color(0xFF4263EB);
  static const lilac = Color(0xFFBFA7FF);
  static const sun = Color(0xFFFFD65C);
  static const mint = Color(0xFF8EE5C2);
  static const white = Color(0xFFFFFDF8);
}

ThemeData buildSpendWiseTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.ink,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.acid,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.blue,
    onSecondary: AppColors.white,
    secondaryContainer: Color(0xFFDDE3FF),
    onSecondaryContainer: AppColors.ink,
    tertiary: AppColors.coral,
    onTertiary: AppColors.white,
    tertiaryContainer: Color(0xFFFFDCD4),
    onTertiaryContainer: AppColors.ink,
    error: Color(0xFFB3261E),
    onError: AppColors.white,
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF410002),
    surface: AppColors.paper,
    onSurface: AppColors.ink,
    surfaceContainerHighest: AppColors.paperDeep,
    onSurfaceVariant: AppColors.inkSoft,
    outline: AppColors.line,
    outlineVariant: Color(0xFFE4DCCB),
    shadow: Color(0x22191712),
    scrim: Color(0x99191712),
    inverseSurface: AppColors.ink,
    onInverseSurface: AppColors.paper,
    inversePrimary: AppColors.acid,
  );

  final base = GoogleFonts.manropeTextTheme();
  final textTheme = base.copyWith(
    displayLarge: GoogleFonts.fraunces(
      fontSize: 64,
      height: 0.95,
      fontWeight: FontWeight.w600,
      letterSpacing: -2.4,
      color: AppColors.ink,
    ),
    displayMedium: GoogleFonts.fraunces(
      fontSize: 44,
      height: 1,
      fontWeight: FontWeight.w600,
      letterSpacing: -1.4,
      color: AppColors.ink,
    ),
    displaySmall: GoogleFonts.fraunces(
      fontSize: 32,
      height: 1.05,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.8,
      color: AppColors.ink,
    ),
    headlineLarge: GoogleFonts.fraunces(
      fontSize: 28,
      height: 1.1,
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
    ),
    headlineMedium: GoogleFonts.fraunces(
      fontSize: 23,
      height: 1.15,
      fontWeight: FontWeight.w600,
      color: AppColors.ink,
    ),
    headlineSmall: GoogleFonts.manrope(
      fontSize: 18,
      height: 1.2,
      fontWeight: FontWeight.w800,
      color: AppColors.ink,
    ),
    titleLarge: GoogleFonts.manrope(
      fontSize: 18,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.3,
      color: AppColors.ink,
    ),
    titleMedium: GoogleFonts.manrope(
      fontSize: 15,
      fontWeight: FontWeight.w800,
      color: AppColors.ink,
    ),
    titleSmall: GoogleFonts.manrope(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
      color: AppColors.ink,
    ),
    bodyLarge: GoogleFonts.manrope(
      fontSize: 15,
      height: 1.5,
      fontWeight: FontWeight.w500,
      color: AppColors.ink,
    ),
    bodyMedium: GoogleFonts.manrope(
      fontSize: 13,
      height: 1.5,
      fontWeight: FontWeight.w500,
      color: AppColors.inkSoft,
    ),
    bodySmall: GoogleFonts.manrope(
      fontSize: 11,
      height: 1.4,
      fontWeight: FontWeight.w600,
      color: AppColors.inkSoft,
    ),
    labelLarge: GoogleFonts.manrope(
      fontSize: 13,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.1,
      color: AppColors.ink,
    ),
    labelMedium: GoogleFonts.manrope(
      fontSize: 11,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.7,
      color: AppColors.inkSoft,
    ),
    labelSmall: GoogleFonts.manrope(
      fontSize: 10,
      fontWeight: FontWeight.w800,
      letterSpacing: 0.8,
      color: AppColors.inkSoft,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.paper,
    fontFamily: GoogleFonts.manrope().fontFamily,
    textTheme: textTheme,
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: AppColors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.line, width: 1.2),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.line,
      thickness: 1,
      space: 1,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.line, width: 1.2),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.line, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.ink, width: 1.6),
      ),
      hintStyle: GoogleFonts.manrope(
        color: AppColors.inkSoft.withValues(alpha: 0.7),
        fontSize: 14,
      ),
      labelStyle: GoogleFonts.manrope(
        color: AppColors.inkSoft,
        fontWeight: FontWeight.w700,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.ink,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        textStyle: GoogleFonts.manrope(fontWeight: FontWeight.w800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        side: const BorderSide(color: AppColors.ink, width: 1.2),
        textStyle: GoogleFonts.manrope(fontWeight: FontWeight.w800),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.ink,
        textStyle: GoogleFonts.manrope(fontWeight: FontWeight.w800),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.white,
      selectedColor: AppColors.acid,
      side: const BorderSide(color: AppColors.line, width: 1.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      labelStyle: GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.ink,
      indicatorColor: AppColors.acid,
      elevation: 0,
      height: 72,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => GoogleFonts.manrope(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: states.contains(WidgetState.selected)
              ? AppColors.ink
              : AppColors.white.withValues(alpha: 0.72),
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? AppColors.ink
              : AppColors.white.withValues(alpha: 0.72),
        ),
      ),
    ),
    navigationRailTheme: const NavigationRailThemeData(
      backgroundColor: AppColors.ink,
      indicatorColor: AppColors.acid,
      selectedIconTheme: IconThemeData(color: AppColors.ink),
      unselectedIconTheme: IconThemeData(color: Color(0xB3FFFFFF)),
      selectedLabelTextStyle: TextStyle(
        color: AppColors.ink,
        fontWeight: FontWeight.w800,
      ),
      unselectedLabelTextStyle: TextStyle(
        color: Color(0xB3FFFFFF),
        fontWeight: FontWeight.w700,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.ink,
      contentTextStyle: GoogleFonts.manrope(color: AppColors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.paper,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.line),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.paper,
      surfaceTintColor: Colors.transparent,
      modalBackgroundColor: AppColors.paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
  );
}

extension AppText on BuildContext {
  TextTheme get text => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;
}
