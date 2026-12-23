import 'package:material_ui/material_ui.dart';

import 'font_manager.dart';
import 'theme_provider.dart';

/// Visual style variants supported by Nova Store.
enum AppThemeVariant {
  standard('Standard', 'Clean Material 3 Expressive surfaces'),
  amoled('AMOLED Black', 'True #000000 dark canvas for OLED displays'),
  translucent('Translucent', 'Subtle frosted glass surfaces and depth');

  const AppThemeVariant(this.label, this.description);
  final String label;
  final String description;
}

/// Generates crisp, commercial-quality Material 3 Expressive themes
/// for Nova Store including a true translucent Liquid Glass theme.
class NovaTheme {
  NovaTheme._();

  /// Original Nova Store brand seed color (deep electric indigo-teal).
  static const Color brandSeed = Color(0xFF4F46E5);
  static const Color accentCyan = Color(0xFF38BDF8);
  static const Color accentTeal = Color(0xFF0D9488);
  static const Color warningAmber = Color(0xFFD97706);
  static const Color successGreen = Color(0xFF059669);
  static const Color dangerRed = Color(0xFFDC2626);

  static ThemeData buildLight({
    ColorScheme? dynamicScheme,
    AppThemeVariant variant = AppThemeVariant.standard,
    FontState? fontState,
  }) {
    final baseScheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: brandSeed,
          brightness: Brightness.light,
        );
    final isTranslucent = variant == AppThemeVariant.translucent;
    final scaffoldBg = isTranslucent
        ? const Color(0xFFF2F4F8)
        : baseScheme.surface;
    final cardColor = isTranslucent
        ? Colors.white.withValues(alpha: 0.72)
        : baseScheme.surfaceContainerLow;

    return _buildTheme(
      colorScheme: baseScheme,
      scaffoldBackgroundColor: scaffoldBg,
      cardColor: cardColor,
      isTranslucent: isTranslucent,
      isAmoled: false,
      isLiquidGlass: false,
      fontState: fontState,
    );
  }

  static ThemeData buildDark({
    ColorScheme? dynamicScheme,
    AppThemeVariant variant = AppThemeVariant.standard,
    FontState? fontState,
  }) {
    final isAmoled = variant == AppThemeVariant.amoled;
    final isTranslucent = variant == AppThemeVariant.translucent;

    final seedScheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: brandSeed,
          brightness: Brightness.dark,
        );

    final colorScheme = isAmoled
        ? seedScheme.copyWith(
            surface: Colors.black,
            surfaceContainerLowest: Colors.black,
            surfaceContainerLow: const Color(0xFF0A0A0D),
            surfaceContainer: const Color(0xFF111116),
            surfaceContainerHigh: const Color(0xFF18181F),
            surfaceContainerHighest: const Color(0xFF202029),
          )
        : seedScheme;

    final scaffoldBg = isAmoled
        ? Colors.black
        : (isTranslucent ? const Color(0xFF0B0E17) : colorScheme.surface);

    final cardColor = isAmoled
        ? const Color(0xFF0E0E12)
        : (isTranslucent
            ? const Color(0xFF171C2B).withValues(alpha: 0.72)
            : colorScheme.surfaceContainerLow);

    return _buildTheme(
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      cardColor: cardColor,
      isTranslucent: isTranslucent,
      isAmoled: isAmoled,
      isLiquidGlass: false,
      fontState: fontState,
    );
  }

  /// True Liquid Glass theme: transparent scaffolds so the layered ambient
  /// backdrop shines through frosted `BackdropFilter` surfaces across every screen.
  static ThemeData buildLiquidGlass({
    ColorScheme? dynamicScheme,
    required LiquidGlassConfig config,
    FontState? fontState,
  }) {
    final isLight = config.isLightGlass;
    final brightness = isLight ? Brightness.light : Brightness.dark;
    final baseScheme = dynamicScheme ??
        ColorScheme.fromSeed(
          seedColor: isLight ? const Color(0xFF4338CA) : const Color(0xFF6366F1),
          brightness: brightness,
        );

    final glassColor = isLight
        ? Colors.white.withValues(alpha: (config.opacity + 0.14).clamp(0.22, 0.78))
        : Color.lerp(
            const Color(0xFF0F172A),
            const Color(0xFFCBD5E1),
            config.brightness * 0.45,
          )!
            .withValues(alpha: config.opacity.clamp(0.14, 0.58));

    final refinedScheme = baseScheme.copyWith(
      surface: Colors.transparent,
      surfaceContainerLowest: Colors.transparent,
      surfaceContainerLow: glassColor,
      surfaceContainer: glassColor,
      surfaceContainerHigh: (isLight ? Colors.white : const Color(0xFF1E293B))
          .withValues(alpha: (config.opacity + 0.08).clamp(0.16, 0.68)),
      surfaceContainerHighest: (isLight ? Colors.white : const Color(0xFF334155))
          .withValues(alpha: (config.opacity + 0.14).clamp(0.22, 0.72)),
      outlineVariant: Colors.white.withValues(alpha: isLight ? 0.62 : 0.22),
    );

    return _buildTheme(
      colorScheme: refinedScheme,
      scaffoldBackgroundColor: Colors.transparent,
      cardColor: glassColor,
      isTranslucent: true,
      isAmoled: false,
      isLiquidGlass: true,
      fontState: fontState,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackgroundColor,
    required Color cardColor,
    required bool isTranslucent,
    required bool isAmoled,
    required bool isLiquidGlass,
    FontState? fontState,
  }) {
    final isDark = colorScheme.brightness == Brightness.dark;
    final outlineColor = isLiquidGlass
        ? Colors.white.withValues(alpha: isDark ? 0.22 : 0.65)
        : (isAmoled
            ? const Color(0xFF22222C)
            : colorScheme.outlineVariant.withValues(alpha: isDark ? 0.45 : 0.65));

    final rawTextTheme = Typography.material2021(
      platform: TargetPlatform.android,
      colorScheme: colorScheme,
    ).englishLike.apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        );

    final textTheme = fontState != null
        ? FontManager.applyToTextTheme(base: rawTextTheme, state: fontState)
        : rawTextTheme;

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackgroundColor,
      canvasColor: isLiquidGlass ? Colors.transparent : null,
      textTheme: textTheme.copyWith(
        headlineMedium: textTheme.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineSmall: textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
        titleLarge: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleMedium: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: -0.1,
        ),
        titleSmall: textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        labelLarge: textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: isLiquidGlass
            ? Colors.transparent
            : (isTranslucent
                ? scaffoldBackgroundColor.withValues(alpha: 0.72)
                : scaffoldBackgroundColor),
        surfaceTintColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: outlineColor, width: isLiquidGlass ? 1.0 : 0.8),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isLiquidGlass
            ? Colors.transparent
            : (isAmoled
                ? const Color(0xFF060608)
                : (isTranslucent
                    ? scaffoldBackgroundColor.withValues(alpha: 0.78)
                    : colorScheme.surfaceContainer)),
        indicatorColor: colorScheme.primaryContainer.withValues(
          alpha: isLiquidGlass ? 0.8 : 1.0,
        ),
        elevation: 0,
        height: 70,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? colorScheme.onSurface
                : colorScheme.onSurfaceVariant,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: selected
                ? colorScheme.onPrimaryContainer
                : colorScheme.onSurfaceVariant,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: isLiquidGlass ? cardColor : null,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: BorderSide(color: outlineColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        side: BorderSide(color: outlineColor, width: isLiquidGlass ? 1.0 : 0.8),
        labelStyle: TextStyle(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w500,
          fontSize: 13,
        ),
        selectedColor: isLiquidGlass
            ? colorScheme.primary.withValues(alpha: isDark ? 0.42 : 0.24)
            : colorScheme.primaryContainer,
        backgroundColor: isLiquidGlass
            ? cardColor
            : (isAmoled
                ? const Color(0xFF0E0E12)
                : colorScheme.surfaceContainerLow),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isLiquidGlass
            ? cardColor
            : (isAmoled
                ? const Color(0xFF101015)
                : (isTranslucent
                    ? (isDark ? Colors.white : Colors.black)
                        .withValues(alpha: 0.06)
                    : colorScheme.surfaceContainerHigh)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: outlineColor, width: isLiquidGlass ? 1.0 : 0.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: outlineColor, width: isLiquidGlass ? 1.0 : 0.6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: outlineColor.withValues(alpha: isLiquidGlass ? 0.45 : 0.8),
        thickness: 0.7,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isLiquidGlass
            ? (isDark ? const Color(0xE61E293B) : const Color(0xF0FFFFFF))
            : null,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: isLiquidGlass ? BorderSide(color: outlineColor) : BorderSide.none,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: isLiquidGlass
            ? (isDark ? const Color(0xCC0F172A) : const Color(0xDDF8FAFC))
            : (isAmoled
                ? const Color(0xFF0E0E12)
                : colorScheme.surfaceContainer),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        showDragHandle: true,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: isLiquidGlass
            ? (isDark ? const Color(0xCC0F172A) : const Color(0xE0FFFFFF))
            : (isAmoled
                ? const Color(0xFF121218)
                : colorScheme.surfaceContainer),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: isLiquidGlass ? BorderSide(color: outlineColor) : BorderSide.none,
        ),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: PredictiveBackPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
        },
      ),
    );
  }
}
