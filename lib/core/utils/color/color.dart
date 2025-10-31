import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppColor {
  final ColorScheme colorScheme;

  AppColor({required this.colorScheme});

  static const Color primary = Colors.deepOrange;
  static const Color secondary = Colors.deepPurple;
  static const Color lightGray = Color(0xffF5F4F8);
  static const Color darkGray = Color(0xFF53587A);
  static const Color lightWhite = Colors.white70;
  static const Color primaryWhite = CupertinoColors.white;
  static const Color darkWhite = Colors.white54;
  static const Color lightBlack = Colors.black26;
  static const Color primaryBlack = Colors.black87;
  static const Color primaryTitle = Color(0xFF234F68);
  static const Color primaryDarkTitle = Color(0xFF252B5C);
  static const Color secondaryTitle = Color(0xFFA1A5C1);
  ///
  static const Color accent = Color(0xFFF18F01);
  static const Color background = Color(0xFFF8F9FA);
  static const Color textPrimary = Color(0xFF2D3047);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF17A2B8);


  // Light Theme
  factory AppColor.lightTheme() => AppColor(
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: primary,
      onPrimary: Colors.white,
      primaryContainer: secondary.withValues(alpha: 0.2),
      onPrimaryContainer: primary,
      secondary: secondary,
      onSecondary: Colors.white,
      secondaryContainer: secondary.withValues(alpha: 0.2),
      onSecondaryContainer: secondary,
      tertiary: Colors.amber[700]!,
      onTertiary: Colors.black,
      tertiaryContainer: Colors.amber[100]!,
      onTertiaryContainer: Colors.amber[900]!,
      error: Colors.red[700]!,
      onError: Colors.white,
      errorContainer: Colors.red[100]!,
      onErrorContainer: Colors.red[700]!,
      surface: Colors.white,
      onSurface: Colors.black,
      surfaceContainerHighest: Colors.grey[200]!,
      onSurfaceVariant: Colors.grey[800]!,
      outline: Colors.grey[400]!,
      outlineVariant: Colors.grey[300]!,
      shadow: Colors.grey.withValues(alpha: 0.4),
      scrim: Colors.black.withValues(alpha: 0.5),
      inverseSurface: Colors.grey[800]!,
      onInverseSurface: Colors.white,
      inversePrimary: primary.withValues(alpha: 0.8),
      surfaceTint: primary.withValues(alpha: 0.1),
    ),
  );

  // Dark Theme
  factory AppColor.darkTheme() => AppColor(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: secondary,
      onPrimary: Colors.white,
      primaryContainer: secondary.withValues(alpha: 0.2),
      onPrimaryContainer: Colors.white,
      secondary: secondary,
      onSecondary: Colors.white,
      secondaryContainer: secondary.withValues(alpha: 0.2),
      onSecondaryContainer: secondary,
      tertiary: Colors.amber[200]!,
      onTertiary: Colors.black,
      tertiaryContainer: Colors.amber[800]!,
      onTertiaryContainer: Colors.amber[200]!,
      error: Colors.red[400]!,
      onError: Colors.black,
      errorContainer: Colors.red[800]!,
      onErrorContainer: Colors.red[100]!,
      surface: const Color(0xFF1E1E1E),
      onSurface: Colors.white,
      surfaceContainerHighest: Colors.grey[800]!,
      onSurfaceVariant: Colors.white,
      outline: Colors.grey[600]!,
      outlineVariant: Colors.grey[700]!,
      shadow: Colors.black,
      scrim: Colors.black.withValues(alpha: 0.7),
      inverseSurface: Colors.grey[300]!,
      onInverseSurface: Colors.black,
      inversePrimary: secondary.withValues(alpha: 0.3),
      surfaceTint: secondary.withValues(alpha: 0.1),
    ),
  );

  static List<ColorScheme> availableColorSchemes = [
    AppColor.lightTheme().colorScheme,
    AppColor.darkTheme().colorScheme,
  ];

  // Color names
  static const String lightThemeColor = 'lightTheme';
  static const String darkThemeColor = 'darkTheme';

  static ColorScheme getColorSchemeByIndex(int index) {
    if (index >= 0 && index < availableColorSchemes.length) {
      return availableColorSchemes[index];
    }
    return availableColorSchemes[0];
  }

  static int getThemeIndex(ColorScheme colorScheme) {
    return availableColorSchemes.indexOf(colorScheme);
  }

  static List<String> themeNames = ['Light Theme', 'Dark Theme'];

  static String getThemeName(int index) {
    switch (index) {
      case 0:
        return 'Light Theme';
      case 1:
        return 'Dark Theme';
      default:
        return 'Unknown Theme';
    }
  }
}
