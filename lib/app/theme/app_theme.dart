import 'package:material_ui/material_ui.dart';
import 'package:podcast_player/app/theme/app_motion.dart';

/// Warm Alabaster / Deep Charcoal / Editorial Vermilion design tokens
/// implementing the approved Nano Banana 3 redesign system.
abstract final class AppTokens {
  // Light palette
  static const lightBg = Color(0xFFF5F2EC);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSurface2 = Color(0xFFECE8E0);
  static const lightLine = Color(0xFFE1DCD2);
  static const lightText = Color(0xFF1A1815);
  static const lightText2 = Color(0xFF6B665D);
  static const lightAccent = Color(0xFFD9481F);
  static const lightAccentSoft = Color(0xFFF7E1D8);

  // Dark palette
  static const darkBg = Color(0xFF12110F);
  static const darkSurface = Color(0xFF1B1A17);
  static const darkSurface2 = Color(0xFF25231F);
  static const darkLine = Color(0xFF2E2C27);
  static const darkText = Color(0xFFF1EDE5);
  static const darkText2 = Color(0xFFA29C90);
  static const darkAccent = Color(0xFFF0693E);
  static const darkAccentSoft = Color(0xFF3A241B);

  // Typography
  static const serifFamily = 'Newsreader';
  static const sansFamily = 'PlusJakartaSans';

  // Spatial rhythm (8pt grid)
  static const double mobileGutter = 20;
  static const double desktopGutter = 32;
  static const double cardRadius = 18;
  static const double heroCardRadius = 22;
  static const double inputRadius = 14;
  static const double pillRadius = 999;

  // Shared control sizes. Phone rows are 360dp, so these stay consistent
  // instead of mixing 32, 36, 38, and 44 on the same screen.
  static const double touchTarget = 48;
  static const double iconButton = 40;
  static const double circleButton = 40;
  static const double controlHeight = 40;
  static const double chipHeight = 36;
  static const double searchHeight = 44;
  static const double rowArt = 52;
  static const double miniPlayerHeight = 56;
  static const double mobileListBottomInset = 128;
  static const double iconSm = 18;
  static const double iconMd = 20;
  static const double iconLg = 22;

  static double listBottomInset(bool isWide) =>
      isWide ? 40 : mobileListBottomInset;

  static const tabularFigures = [FontFeature.tabularFigures()];
}

/// Concise responsive layout helpers replacing repeated `MediaQuery.sizeOf` checks.
extension PodkastLayoutContext on BuildContext {
  bool get isWide => MediaQuery.sizeOf(this).width >= 840;
  double get hPad => isWide ? AppTokens.desktopGutter : AppTokens.mobileGutter;
}

ThemeData _buildTheme({
  required Brightness brightness,
  required Color bg,
  required Color surface,
  required Color surface2,
  required Color line,
  required Color text,
  required Color text2,
  required Color accent,
  required Color onAccent,
  required Color accentSoft,
}) {
  final scheme = ColorScheme(
    brightness: brightness,
    primary: accent,
    onPrimary: onAccent,
    primaryContainer: accentSoft,
    onPrimaryContainer: accent,
    secondary: accent,
    onSecondary: onAccent,
    secondaryContainer: accentSoft,
    onSecondaryContainer: accent,
    error: brightness == Brightness.dark
        ? const Color(0xFFFF8A78)
        : const Color(0xFFB3321F),
    onError: brightness == Brightness.dark
        ? const Color(0xFF16110E)
        : Colors.white,
    surface: surface,
    onSurface: text,
    onSurfaceVariant: text2,
    surfaceContainerHighest: surface2,
    outline: line,
    outlineVariant: line,
  );

  final baseText = (brightness == Brightness.dark
          ? Typography.material2021().white
          : Typography.material2021().black)
      .apply(fontFamily: AppTokens.sansFamily);

  final textTheme = baseText.copyWith(
    headlineLarge: TextStyle(
      fontFamily: AppTokens.serifFamily,
      fontSize: 32,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.5,
      height: 1.15,
      color: text,
    ),
    headlineMedium: TextStyle(
      fontFamily: AppTokens.serifFamily,
      fontSize: 26,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.35,
      height: 1.2,
      color: text,
    ),
    headlineSmall: TextStyle(
      fontFamily: AppTokens.serifFamily,
      fontSize: 22,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.25,
      height: 1.24,
      color: text,
    ),
    titleLarge: TextStyle(
      fontFamily: AppTokens.serifFamily,
      fontSize: 20,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      color: text,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
      height: 1.3,
      color: text,
    ),
    titleSmall: TextStyle(
      fontSize: 14.5,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.05,
      height: 1.3,
      color: text,
    ),
    bodyLarge: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: text,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.45,
      color: text,
    ),
    bodySmall: TextStyle(
      fontSize: 12.5,
      fontWeight: FontWeight.w400,
      height: 1.35,
      color: text2,
    ),
    labelLarge: TextStyle(
      fontSize: 13.5,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      color: text,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
      color: text2,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.15,
      color: text2,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    scaffoldBackgroundColor: bg,
    colorScheme: scheme,
    textTheme: textTheme,
    dividerColor: line,
    dividerTheme: DividerThemeData(color: line, thickness: 1, space: 1),
    splashFactory: InkSparkle.splashFactory,
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: EditorialPageTransitionsBuilder(),
        TargetPlatform.iOS: EditorialPageTransitionsBuilder(),
        TargetPlatform.windows: EditorialPageTransitionsBuilder(),
        TargetPlatform.macOS: EditorialPageTransitionsBuilder(),
        TargetPlatform.linux: EditorialPageTransitionsBuilder(),
        TargetPlatform.fuchsia: EditorialPageTransitionsBuilder(),
      },
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: bg,
      foregroundColor: text,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      elevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: text, size: 22),
    ),
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        side: BorderSide(color: line),
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
      dragHandleColor: line,
      dragHandleSize: const Size(38, 4),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: line),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: onAccent,
        elevation: 0,
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: surface,
        foregroundColor: text,
        side: BorderSide(color: line),
        shape: const StadiumBorder(),
        textStyle: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: accent,
        textStyle: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(foregroundColor: text),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.white;
        return brightness == Brightness.dark
            ? const Color(0xFFD5CFC4)
            : Colors.white;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return accent;
        return surface2;
      }),
      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return Colors.transparent;
        return line;
      }),
      trackOutlineWidth: const WidgetStatePropertyAll(1),
    ),
    sliderTheme: SliderThemeData(
      activeTrackColor: accent,
      inactiveTrackColor: line,
      thumbColor: accent,
      overlayColor: accent.withValues(alpha: 0.14),
      trackHeight: 3,
      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: accent,
      linearTrackColor: line,
      circularTrackColor: line,
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        ),
        side: WidgetStatePropertyAll(BorderSide(color: line)),
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.selected) ? accentSoft : surface,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected) ? accent : text2,
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      showCheckmark: false,
      side: BorderSide(color: line),
      backgroundColor: surface,
      selectedColor: accentSoft,
      labelStyle: TextStyle(
        color: text,
        fontSize: 13,
        fontWeight: FontWeight.w500,
      ),
      shape: const StadiumBorder(),
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: surface,
      surfaceTintColor: Colors.transparent,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: line),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: text,
      contentTextStyle: TextStyle(
        color: bg,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 4,
    ),
  );
}

ThemeData buildLightTheme() => _buildTheme(
  brightness: Brightness.light,
  bg: AppTokens.lightBg,
  surface: AppTokens.lightSurface,
  surface2: AppTokens.lightSurface2,
  line: AppTokens.lightLine,
  text: AppTokens.lightText,
  text2: AppTokens.lightText2,
  accent: AppTokens.lightAccent,
  onAccent: Colors.white,
  accentSoft: AppTokens.lightAccentSoft,
);

ThemeData buildDarkTheme() => _buildTheme(
  brightness: Brightness.dark,
  bg: AppTokens.darkBg,
  surface: AppTokens.darkSurface,
  surface2: AppTokens.darkSurface2,
  line: AppTokens.darkLine,
  text: AppTokens.darkText,
  text2: AppTokens.darkText2,
  accent: AppTokens.darkAccent,
  onAccent: const Color(0xFF16110E),
  accentSoft: AppTokens.darkAccentSoft,
);
