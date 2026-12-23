import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/theme_provider.dart';
import '../../data/repositories/store_providers.dart';
import 'liquid_glass.dart';

/// Main bottom-navigation shell hosting the 5 primary Nova Store tabs.
/// Renders a floating frosted-glass navigation pill when Liquid Glass is active.
class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final updatesAsync = ref.watch(availableUpdatesProvider);
    final updateCount =
        updatesAsync.value?.where((u) => !u.isIgnored).length ?? 0;
    final isGlass = ref.watch(themeSettingsProvider).isLiquidGlass;

    void onSelect(int index) {
      navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      );
    }

    return Scaffold(
      extendBody: isGlass,
      backgroundColor: isGlass ? Colors.transparent : null,
      body: navigationShell,
      bottomNavigationBar: isGlass
          ? GlassFloatingNavBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: onSelect,
              updateCount: updateCount,
            )
          : NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: onSelect,
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home_rounded),
                  label: 'Home',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore_rounded),
                  label: 'Explore',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: updateCount > 0,
                    label: Text('$updateCount'),
                    child: const Icon(Icons.system_update_outlined),
                  ),
                  selectedIcon: Badge(
                    isLabelVisible: updateCount > 0,
                    label: Text('$updateCount'),
                    child: const Icon(Icons.system_update_rounded),
                  ),
                  label: 'Updates',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.apps_outlined),
                  selectedIcon: Icon(Icons.apps_rounded),
                  label: 'Installed',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings_rounded),
                  label: 'Settings',
                ),
              ],
            ),
    );
  }
}
