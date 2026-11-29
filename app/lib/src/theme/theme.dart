import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../core/app_look.dart';

/// CyberDog's theme for the chosen look: the light one, or Desert.
ThemeData nightdropTheme() => AppLook.desert.value ? _desertTheme() : _lightTheme();

/// Desert: sepia paper, dark brown ink, one muted teal accent, square corners, a pixel face for
/// titles and a monospaced one for text, as on the desert version of the site.
ThemeData _desertTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF4A766F),
    brightness: Brightness.light,
  ).copyWith(
    primary: const Color(0xFF4A766F),
    onPrimary: const Color(0xFFFFFAF0),
    primaryContainer: const Color(0xFFD6BD94),
    onPrimaryContainer: const Color(0xFF2B1D14),
    secondary: const Color(0xFF3F6A64),
    onSecondary: const Color(0xFFFFFAF0),
    secondaryContainer: const Color(0xFFE3D0AC),
    onSecondaryContainer: const Color(0xFF2B1D14),
    tertiary: const Color(0xFF9C4A2E),
    onTertiary: const Color(0xFFFFFAF0),
    surface: const Color(0xFFEBDCBC),
    onSurface: const Color(0xFF2B1D14),
    onSurfaceVariant: const Color(0xFF5A402B),
    surfaceContainerLowest: const Color(0xFFFFFAF0),
    surfaceContainerLow: const Color(0xFFF6ECD6),
    surfaceContainer: const Color(0xFFF6ECD6),
    surfaceContainerHigh: const Color(0xFFF6ECD6),
    surfaceContainerHighest: const Color(0xFFF6ECD6),
    outline: const Color(0xFF94704F),
    outlineVariant: const Color(0xFFC4A97E),
  );
  const square = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2)));
  const outlined = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(2)),
    side: BorderSide(color: Color(0xFF2B1D14), width: 2),
  );
  const pixel = TextStyle(fontFamily: 'Pixel', fontFamilyFallback: ['PixelCyrillic'], fontWeight: FontWeight.w400);
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: 'PlexMono',
    fontFamilyFallback: const ['PlexMonoCyrillic'],
  );
  final text = base.textTheme.apply(
    fontFamily: 'PlexMono',
    bodyColor: scheme.onSurface,
    displayColor: scheme.onSurface,
  );
  return base.copyWith(
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: text.copyWith(
      titleLarge: text.titleLarge?.merge(pixel).copyWith(fontSize: 15, height: 1.5),
      headlineSmall: text.headlineSmall?.merge(pixel).copyWith(fontSize: 17, height: 1.5),
      headlineMedium: text.headlineMedium?.merge(pixel).copyWith(fontSize: 19, height: 1.5),
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      titleTextStyle: TextStyle(fontFamily: 'Pixel', fontFamilyFallback: ['PixelCyrillic'], fontSize: 14, height: 1.5, color: Color(0xFF2B1D14)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: outlined,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: const TextStyle(fontFamily: 'PlexMono', fontFamilyFallback: ['PlexMonoCyrillic'], fontWeight: FontWeight.w600, fontSize: 14),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(shape: outlined)),
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(shape: square)),
    cardTheme: const CardThemeData(shape: outlined, elevation: 0),
    dialogTheme: const DialogThemeData(shape: outlined),
    bottomSheetTheme: const BottomSheetThemeData(shape: outlined),
    snackBarTheme: const SnackBarThemeData(shape: square, behavior: SnackBarBehavior.floating),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
    ),
    navigationBarTheme: const NavigationBarThemeData(indicatorShape: square),
    navigationRailTheme: const NavigationRailThemeData(indicatorShape: square),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(shape: outlined),
    chipTheme: const ChipThemeData(shape: square),
  );
}

/// CyberDog's light theme: white and silver surfaces with one blue accent.
ThemeData _lightTheme() {
  // The palette of the site: near-white surfaces, ink text, a blue-to-cyan accent, nothing warm.
  final scheme = ColorScheme.fromSeed(
    seedColor: const Color(0xFF1F6FFF),
    brightness: Brightness.light,
  ).copyWith(
    primary: const Color(0xFF1F6FFF),
    onPrimary: const Color(0xFFFFFFFF),
    primaryContainer: const Color(0xFFE3EEFF),
    onPrimaryContainer: const Color(0xFF0B2A66),
    secondary: const Color(0xFF1F7BFF),
    onSecondary: const Color(0xFFFFFFFF),
    secondaryContainer: const Color(0xFFE8F1FF),
    onSecondaryContainer: const Color(0xFF0B111D),
    tertiary: const Color(0xFF19B8F2),
    onTertiary: const Color(0xFFFFFFFF),
    surface: const Color(0xFFF6F8FC),
    onSurface: const Color(0xFF0B111D),
    onSurfaceVariant: const Color(0xFF5C697D),
    surfaceContainerLowest: const Color(0xFFFFFFFF),
    surfaceContainerLow: const Color(0xFFFBFCFE),
    surfaceContainer: const Color(0xFFFFFFFF),
    surfaceContainerHigh: const Color(0xFFFFFFFF),
    surfaceContainerHighest: const Color(0xFFFFFFFF),
    outline: const Color(0xFF8E99AA),
    outlineVariant: const Color(0xFFDCE4EF),
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    // Screens are see-through: the light backdrop painted behind the whole app shows under them
    // (see AppBackdrop, installed by the MaterialApp builder).
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      // Dark status-bar icons over the light backdrop.
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
        textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    // Render color emoji on Linux, which may have no emoji font, so emoji would otherwise appear
    // as missing-glyph boxes. Not on Windows: the bundled font is COLRv1, which Flutter's
    // DirectWrite path there draws as nothing (every emoji was blank), while the system's
    // Segoe UI Emoji is found by the normal fallback.
    fontFamily: 'Inter',
    fontFamilyFallback: defaultTargetPlatform == TargetPlatform.windows
        ? const ['InterCyrillic']
        : const ['InterCyrillic', 'NotoColorEmoji'],
  );
}
