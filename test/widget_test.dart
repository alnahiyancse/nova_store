import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nova_store/core/database/app_database.dart';
import 'package:nova_store/core/theme/theme_provider.dart';
import 'package:nova_store/data/repositories/store_providers.dart';
import 'package:nova_store/main.dart';
import 'package:nova_store/shared/components/liquid_glass.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Nova Store renders 5-tab navigation shell', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final testDb = AppDatabase(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          appDatabaseProvider.overrideWithValue(testDb),
        ],
        child: const NovaStoreApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Updates'), findsOneWidget);
    expect(find.text('Installed'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await testDb.close();
  });

  testWidgets('Liquid Glass theme activates floating glass nav bar',
      (tester) async {
    SharedPreferences.setMockInitialValues({
      'theme_option': AppThemeOption.liquidGlass.index,
      'glass_blur_sigma': 18.0,
      'glass_opacity': 0.28,
      'glass_brightness': 0.20,
    });
    final prefs = await SharedPreferences.getInstance();
    final testDb = AppDatabase(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          appDatabaseProvider.overrideWithValue(testDb),
        ],
        child: const NovaStoreApp(),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.byType(GlassFloatingNavBar), findsOneWidget);
    expect(find.byType(BackdropFilter), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 50));
    await testDb.close();
  });
}
