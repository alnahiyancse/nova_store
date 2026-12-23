import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_card.dart';
import '../../shared/components/empty_state.dart';

final favoriteAppsListProvider = FutureProvider<List<StoreApp>>((ref) async {
  final favs = ref.watch(favoritePackagesProvider).value ?? const {};
  if (favs.isEmpty) return const [];
  final rows = await ref.watch(appDatabaseProvider).getAppsByPackages(favs);
  final seen = <String>{};
  final result = <StoreApp>[];
  for (final r in rows) {
    if (seen.add(r.packageName)) {
      result.add(StoreApp.fromDb(r));
    }
  }
  return result;
});

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appsAsync = ref.watch(favoriteAppsListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: appsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyStateView(
          icon: Icons.error_outline_rounded,
          title: 'Failed to load favorites',
          message: e.toString(),
        ),
        data: (apps) {
          if (apps.isEmpty) {
            return const EmptyStateView(
              icon: Icons.favorite_outline_rounded,
              title: 'No favorites yet',
              message:
                  'Tap the heart icon on any app details page to bookmark it here.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: apps.length,
            separatorBuilder: (_, __) =>
                const Divider(indent: 84, endIndent: 16),
            itemBuilder: (_, i) {
              final app = apps[i];
              return AppListTile(
                app: app,
                onTap: () => context.push(
                  '/app/${Uri.encodeComponent(app.packageName)}',
                ),
              );
            },
          );
        },
      ),
    );
  }
}
