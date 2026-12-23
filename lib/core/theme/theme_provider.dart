import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';
import 'app_theme.dart';

/// Primary user-facing theme selection.
enum AppThemeOption {
  system('System Default', 'Follow device light/dark setting'),
  light('Light', 'Crisp daylight Material 3 surfaces'),
  dark('Dark', 'Deep night Material 3 surfaces'),
  liquidGlass('Liquid Glass', 'Translucent frosted glass & refraction');

  const AppThemeOption(this.label, this.description);
  final String label;
  final String description;
}

/// Ambient backdrop palettes used behind translucent Liquid Glass surfaces.
enum GlassBackgroundPreset {
  aurora('Aurora', [Color(0xFF1A103C), Color(0xFF0F2942), Color(0xFF0D4A4E)]),
  ocean('Ocean', [Color(0xFF081A2E), Color(0xFF0E3A5C), Color(0xFF125E75)]),
  twilight('Twilight', [Color(0xFF1F0C2E), Color(0xFF3B1554), Color(0xFF1B2B5C)]),
  minimal('Minimal', [Color(0xFF10131C), Color(0xFF171C29), Color(0xFF1E2536)]);

  const GlassBackgroundPreset(this.label, this.colors);
  final String label;
  final List<Color> colors;

  List<Color> lightColors() {
    switch (this) {
      case GlassBackgroundPreset.aurora:
        return const [Color(0xFFEAE6FF), Color(0xFFD9EEFA), Color(0xFFD8F5EE)];
      case GlassBackgroundPreset.ocean:
        return const [Color(0xFFDCEEFF), Color(0xFFCDE9F6), Color(0xFFD8F3F5)];
      case GlassBackgroundPreset.twilight:
        return const [Color(0xFFF1E3FA), Color(0xFFE6DCFA), Color(0xFFDCE8FC)];
      case GlassBackgroundPreset.minimal:
        return const [Color(0xFFF2F4F8), Color(0xFFE9EDF5), Color(0xFFE3E8F2)];
    }
  }
}

/// Persisted customization settings for the Liquid Glass theme.
class LiquidGlassConfig {
  const LiquidGlassConfig({
    this.opacity = 0.24,
    this.blurSigma = 16.0,
    this.brightness = 0.18,
    this.backgroundPreset = GlassBackgroundPreset.aurora,
  });

  /// Translucent surface alpha (0.10 – 0.65).
  final double opacity;

  /// BackdropFilter Gaussian blur sigma (0 – 28).
  final double blurSigma;

  /// 0.0 = dark smoked glass, 1.0 = luminous frosted light glass.
  final double brightness;

  final GlassBackgroundPreset backgroundPreset;

  bool get isLightGlass => brightness >= 0.52;

  LiquidGlassConfig copyWith({
    double? opacity,
    double? blurSigma,
    double? brightness,
    GlassBackgroundPreset? backgroundPreset,
  }) {
    return LiquidGlassConfig(
      opacity: (opacity ?? this.opacity).clamp(0.10, 0.65),
      blurSigma: (blurSigma ?? this.blurSigma).clamp(0.0, 28.0),
      brightness: (brightness ?? this.brightness).clamp(0.0, 1.0),
      backgroundPreset: backgroundPreset ?? this.backgroundPreset,
    );
  }
}

class ThemeSettings {
  const ThemeSettings({
    this.option = AppThemeOption.system,
    this.mode = ThemeMode.system,
    this.variant = AppThemeVariant.standard,
    this.useDynamicColor = true,
    this.glass = const LiquidGlassConfig(),
  });

  final AppThemeOption option;
  final ThemeMode mode;
  final AppThemeVariant variant;
  final bool useDynamicColor;
  final LiquidGlassConfig glass;

  bool get isLiquidGlass => option == AppThemeOption.liquidGlass;

  ThemeSettings copyWith({
    AppThemeOption? option,
    ThemeMode? mode,
    AppThemeVariant? variant,
    bool? useDynamicColor,
    LiquidGlassConfig? glass,
  }) {
    return ThemeSettings(
      option: option ?? this.option,
      mode: mode ?? this.mode,
      variant: variant ?? this.variant,
      useDynamicColor: useDynamicColor ?? this.useDynamicColor,
      glass: glass ?? this.glass,
    );
  }
}

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

class ThemeSettingsNotifier extends Notifier<ThemeSettings> {
  static const _prefThemeOption = 'theme_option';
  static const _prefGlassOpacity = 'glass_opacity';
  static const _prefGlassBlur = 'glass_blur_sigma';
  static const _prefGlassBrightness = 'glass_brightness';
  static const _prefGlassPreset = 'glass_bg_preset';

  @override
  ThemeSettings build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final optionIndex = prefs.getInt(_prefThemeOption);
    final modeIndex = prefs.getInt(AppConstants.prefThemeMode);
    final variantIndex = prefs.getInt(AppConstants.prefThemeVariant);
    final dynamicColor = prefs.getBool(AppConstants.prefDynamicColor) ?? true;

    final option = (optionIndex != null &&
            optionIndex >= 0 &&
            optionIndex < AppThemeOption.values.length)
        ? AppThemeOption.values[optionIndex]
        : AppThemeOption.system;

    final mode = option == AppThemeOption.light
        ? ThemeMode.light
        : option == AppThemeOption.dark
            ? ThemeMode.dark
            : option == AppThemeOption.liquidGlass
                ? ((prefs.getDouble(_prefGlassBrightness) ?? 0.18) >= 0.52
                    ? ThemeMode.light
                    : ThemeMode.dark)
                : ((modeIndex != null &&
                        modeIndex >= 0 &&
                        modeIndex < ThemeMode.values.length)
                    ? ThemeMode.values[modeIndex]
                    : ThemeMode.system);

    final variant = (variantIndex != null &&
            variantIndex >= 0 &&
            variantIndex < AppThemeVariant.values.length)
        ? AppThemeVariant.values[variantIndex]
        : AppThemeVariant.standard;

    final presetIndex = prefs.getInt(_prefGlassPreset);
    final preset = (presetIndex != null &&
            presetIndex >= 0 &&
            presetIndex < GlassBackgroundPreset.values.length)
        ? GlassBackgroundPreset.values[presetIndex]
        : GlassBackgroundPreset.aurora;

    final glass = LiquidGlassConfig(
      opacity: (prefs.getDouble(_prefGlassOpacity) ?? 0.24).clamp(0.10, 0.65),
      blurSigma: (prefs.getDouble(_prefGlassBlur) ?? 16.0).clamp(0.0, 28.0),
      brightness:
          (prefs.getDouble(_prefGlassBrightness) ?? 0.18).clamp(0.0, 1.0),
      backgroundPreset: preset,
    );

    return ThemeSettings(
      option: option,
      mode: mode,
      variant: variant,
      useDynamicColor: dynamicColor,
      glass: glass,
    );
  }

  Future<void> setThemeOption(AppThemeOption option) async {
    final mode = switch (option) {
      AppThemeOption.system => ThemeMode.system,
      AppThemeOption.light => ThemeMode.light,
      AppThemeOption.dark => ThemeMode.dark,
      AppThemeOption.liquidGlass =>
        state.glass.isLightGlass ? ThemeMode.light : ThemeMode.dark,
    };
    state = state.copyWith(option: option, mode: mode);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(_prefThemeOption, option.index);
    await prefs.setInt(AppConstants.prefThemeMode, mode.index);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final option = switch (mode) {
      ThemeMode.system => AppThemeOption.system,
      ThemeMode.light => AppThemeOption.light,
      ThemeMode.dark => AppThemeOption.dark,
    };
    state = state.copyWith(option: option, mode: mode);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(_prefThemeOption, option.index);
    await prefs.setInt(AppConstants.prefThemeMode, mode.index);
  }

  Future<void> setThemeVariant(AppThemeVariant variant) async {
    state = state.copyWith(variant: variant);
    await ref
        .read(sharedPreferencesProvider)
        .setInt(AppConstants.prefThemeVariant, variant.index);
  }

  Future<void> setUseDynamicColor(bool value) async {
    state = state.copyWith(useDynamicColor: value);
    await ref
        .read(sharedPreferencesProvider)
        .setBool(AppConstants.prefDynamicColor, value);
  }

  Future<void> setGlassOpacity(double opacity) async {
    final next = state.glass.copyWith(opacity: opacity);
    state = state.copyWith(glass: next);
    await ref
        .read(sharedPreferencesProvider)
        .setDouble(_prefGlassOpacity, next.opacity);
  }

  Future<void> setGlassBlur(double blurSigma) async {
    final next = state.glass.copyWith(blurSigma: blurSigma);
    state = state.copyWith(glass: next);
    await ref
        .read(sharedPreferencesProvider)
        .setDouble(_prefGlassBlur, next.blurSigma);
  }

  Future<void> setGlassBrightness(double brightness) async {
    final next = state.glass.copyWith(brightness: brightness);
    final nextMode = state.isLiquidGlass
        ? (next.isLightGlass ? ThemeMode.light : ThemeMode.dark)
        : state.mode;
    state = state.copyWith(glass: next, mode: nextMode);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setDouble(_prefGlassBrightness, next.brightness);
    if (state.isLiquidGlass) {
      await prefs.setInt(AppConstants.prefThemeMode, nextMode.index);
    }
  }

  Future<void> setGlassBackgroundPreset(GlassBackgroundPreset preset) async {
    final next = state.glass.copyWith(backgroundPreset: preset);
    state = state.copyWith(glass: next);
    await ref
        .read(sharedPreferencesProvider)
        .setInt(_prefGlassPreset, preset.index);
  }
}

final themeSettingsProvider =
    NotifierProvider<ThemeSettingsNotifier, ThemeSettings>(
  ThemeSettingsNotifier.new,
);
