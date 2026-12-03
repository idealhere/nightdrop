import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../core/app_look.dart';

/// CyberDog's theme for the chosen look.
ThemeData nightdropTheme() => switch (AppLook.current.value) {
      Look.light => _lightTheme(),
      Look.desert => _skinTheme(_desert),
      Look.terminal => _skinTheme(_terminal),
      Look.field => _skinTheme(_field),
      Look.arctic => _skinTheme(_arctic),
    };

/// What sets one look apart: its colours, its faces and how its controls are edged.
class _Skin {
  const _Skin({
    required this.brightness,
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.tertiary,
    required this.surface,
    required this.panel,
    required this.panelHigh,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.outline,
    required this.outlineVariant,
    required this.edge,
    required this.edgeWidth,
    required this.body,
    required this.bodyFallback,
    required this.title,
    required this.titleFallback,
    required this.titleScale,
  });

  final Brightness brightness;
  final Color primary, onPrimary, secondary, tertiary, surface, panel, panelHigh, onSurface, onSurfaceVariant;
  final Color outline, outlineVariant, edge;
  final double edgeWidth, titleScale;
  final String body, bodyFallback, title, titleFallback;
}

/// Desert: sepia paper, dark brown ink, one muted teal accent, a pixel face for titles.
const _desert = _Skin(
  brightness: Brightness.light,
  primary: Color(0xFF4A766F), onPrimary: Color(0xFFFFFAF0), secondary: Color(0xFF3F6A64), tertiary: Color(0xFF9C4A2E),
  surface: Color(0xFFEBDCBC), panel: Color(0xFFF6ECD6), panelHigh: Color(0xFFFFFAF0),
  onSurface: Color(0xFF2B1D14), onSurfaceVariant: Color(0xFF5A402B),
  outline: Color(0xFF94704F), outlineVariant: Color(0xFFC4A97E), edge: Color(0xFF2B1D14), edgeWidth: 2,
  body: 'PlexMono', bodyFallback: 'PlexMonoCyrillic', title: 'Pixel', titleFallback: 'PixelCyrillic', titleScale: .8,
);

/// Terminal: a dark tube, green phosphor text, monospaced throughout.
const _terminal = _Skin(
  brightness: Brightness.dark,
  primary: Color(0xFF2F7A45), onPrimary: Color(0xFFE8FFE9), secondary: Color(0xFF58D978), tertiary: Color(0xFF8CF0A2),
  surface: Color(0xFF0B100C), panel: Color(0xFF101811), panelHigh: Color(0xFF132017),
  onSurface: Color(0xFFC4F7CC), onSurfaceVariant: Color(0xFF8CC49A),
  outline: Color(0xFF3A6B45), outlineVariant: Color(0xFF1F3324), edge: Color(0xFF58D978), edgeWidth: 1,
  body: 'PlexMono', bodyFallback: 'PlexMonoCyrillic', title: 'PlexMono', titleFallback: 'PlexMonoCyrillic', titleScale: 1,
);

/// Field: khaki and olive, condensed stencil-like titles, one signal orange.
const _field = _Skin(
  brightness: Brightness.light,
  primary: Color(0xFFB8541A), onPrimary: Color(0xFFFFFFFF), secondary: Color(0xFF4B5320), tertiary: Color(0xFF7A7046),
  surface: Color(0xFFCFC4A0), panel: Color(0xFFE6DDBD), panelHigh: Color(0xFFEFE8CF),
  onSurface: Color(0xFF1F2316), onSurfaceVariant: Color(0xFF3F4430),
  outline: Color(0xFF4B5320), outlineVariant: Color(0xFF9E9572), edge: Color(0xFF1F2316), edgeWidth: 2,
  body: 'Inter', bodyFallback: 'InterCyrillic', title: 'Oswald', titleFallback: 'OswaldCyrillic', titleScale: 1.08,
);

/// Arctic: snow and ice, deep pine text, signal red.
const _arctic = _Skin(
  brightness: Brightness.light,
  primary: Color(0xFFC8352A), onPrimary: Color(0xFFFFFFFF), secondary: Color(0xFF2C5A4C), tertiary: Color(0xFF4F7D92),
  surface: Color(0xFFF4F8FA), panel: Color(0xFFFFFFFF), panelHigh: Color(0xFFFFFFFF),
  onSurface: Color(0xFF173129), onSurfaceVariant: Color(0xFF4F655D),
  outline: Color(0xFF8DA4AE), outlineVariant: Color(0xFFD7E4EA), edge: Color(0xFFD7E4EA), edgeWidth: 1,
  body: 'Inter', bodyFallback: 'InterCyrillic', title: 'Manrope', titleFallback: 'ManropeCyrillic', titleScale: 1,
);

/// A theme from a skin: square corners, the skin's edges on buttons and sheets, its faces.
ThemeData _skinTheme(_Skin k) {
  final scheme = ColorScheme.fromSeed(seedColor: k.primary, brightness: k.brightness).copyWith(
    primary: k.primary,
    onPrimary: k.onPrimary,
    primaryContainer: k.panelHigh,
    onPrimaryContainer: k.onSurface,
    secondary: k.secondary,
    onSecondary: k.brightness == Brightness.dark ? const Color(0xFF07120A) : const Color(0xFFFFFFFF),
    secondaryContainer: k.panelHigh,
    onSecondaryContainer: k.onSurface,
    tertiary: k.tertiary,
    surface: k.surface,
    onSurface: k.onSurface,
    onSurfaceVariant: k.onSurfaceVariant,
    surfaceContainerLowest: k.panelHigh,
    surfaceContainerLow: k.panel,
    surfaceContainer: k.panel,
    surfaceContainerHigh: k.panel,
    surfaceContainerHighest: k.panelHigh,
    outline: k.outline,
    outlineVariant: k.outlineVariant,
  );
  const square = RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(2)));
  final edged = RoundedRectangleBorder(
    borderRadius: const BorderRadius.all(Radius.circular(2)),
    side: BorderSide(color: k.edge, width: k.edgeWidth),
  );
  final title = TextStyle(fontFamily: k.title, fontFamilyFallback: [k.titleFallback], fontWeight: FontWeight.w600);
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: k.body,
    fontFamilyFallback: [k.bodyFallback],
  );
  final text = base.textTheme.apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface);
  TextStyle? big(TextStyle? t, double size) => t?.merge(title).copyWith(fontSize: size * k.titleScale, height: 1.35);
  return base.copyWith(
    scaffoldBackgroundColor: Colors.transparent,
    textTheme: text.copyWith(
      titleLarge: big(text.titleLarge, 17),
      headlineSmall: big(text.headlineSmall, 20),
      headlineMedium: big(text.headlineMedium, 23),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.transparent,
      scrolledUnderElevation: 0,
      systemOverlayStyle: k.brightness == Brightness.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      titleTextStyle: title.copyWith(fontSize: 17 * k.titleScale, height: 1.35, color: scheme.onSurface),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        shape: edged,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: TextStyle(fontFamily: k.body, fontFamilyFallback: [k.bodyFallback], fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(shape: edged)),
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(shape: square)),
    cardTheme: CardThemeData(shape: edged, elevation: 0),
    dialogTheme: DialogThemeData(shape: edged),
    bottomSheetTheme: BottomSheetThemeData(shape: edged),
    snackBarTheme: const SnackBarThemeData(shape: square, behavior: SnackBarBehavior.floating),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(2))),
    ),
    navigationBarTheme: const NavigationBarThemeData(indicatorShape: square),
    navigationRailTheme: const NavigationRailThemeData(indicatorShape: square),
    floatingActionButtonTheme: FloatingActionButtonThemeData(shape: edged),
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
