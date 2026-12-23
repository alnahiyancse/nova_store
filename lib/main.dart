import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/constants/app_constants.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/font_manager.dart';
import 'core/theme/theme_provider.dart';
import 'data/services/background_sync_service.dart';
import 'shared/components/liquid_glass.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  await BackgroundSyncService.initialize();
  final autoSync = prefs.getBool(AppConstants.prefAutoSyncEnabled) ?? true;
  final wifiOnly = prefs.getBool(AppConstants.prefWifiOnly) ?? true;
  await BackgroundSyncService.schedulePeriodicSync(
    enabled: autoSync,
    wifiOnly: wifiOnly,
  );

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const NovaStoreApp(),
    ),
  );
}

class NovaStoreApp extends ConsumerWidget {
  const NovaStoreApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeSettings = ref.watch(themeSettingsProvider);
    final fontState = ref.watch(fontManagerProvider);
    final router = ref.watch(appRouterProvider);

    return DynamicColorBuilder(
      builder: (lightDynamic, darkDynamic) {
        final useDyn = themeSettings.useDynamicColor;
        final isGlass = themeSettings.isLiquidGlass;

        final lightTheme = isGlass
            ? NovaTheme.buildLiquidGlass(
                dynamicScheme: useDyn ? lightDynamic : null,
                config: themeSettings.glass,
                fontState: fontState,
              )
            : NovaTheme.buildLight(
                dynamicScheme: useDyn ? lightDynamic : null,
                variant: themeSettings.variant,
                fontState: fontState,
              );

        final darkTheme = isGlass
            ? NovaTheme.buildLiquidGlass(
                dynamicScheme: useDyn ? darkDynamic : null,
                config: themeSettings.glass,
                fontState: fontState,
              )
            : NovaTheme.buildDark(
                dynamicScheme: useDyn ? darkDynamic : null,
                variant: themeSettings.variant,
                fontState: fontState,
              );

        return MaterialApp.router(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          themeMode: themeSettings.mode,
          theme: lightTheme,
          darkTheme: darkTheme,
          themeAnimationDuration: const Duration(milliseconds: 320),
          themeAnimationCurve: Curves.easeOutCubic,
          routerConfig: router,
          builder: (context, child) {
            return LiquidGlassBackdrop(
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}
