import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';

final featuredAppsProvider = FutureProvider<List<StoreApp>>((ref) async {
  ref.watch(repositoriesProvider);
  final db = ref.watch(appDatabaseProvider);
  final featured = await db.getFeaturedApps(limit: 12);
  if (featured.isNotEmpty) {
    return featured.map(StoreApp.fromDb).toList();
  }
  final fallback = await db.getRecentlyUpdated(limit: 8);
  return fallback.map(StoreApp.fromDb).toList();
});

final recentlyUpdatedAppsProvider = FutureProvider<List<StoreApp>>((ref) async {
  ref.watch(repositoriesProvider);
  final rows =
      await ref.watch(appDatabaseProvider).getRecentlyUpdated(limit: 16);
  return rows.map(StoreApp.fromDb).toList();
});

final recentlyAddedAppsProvider = FutureProvider<List<StoreApp>>((ref) async {
  ref.watch(repositoriesProvider);
  final rows = await ref.watch(appDatabaseProvider).getRecentlyAdded(limit: 16);
  return rows.map(StoreApp.fromDb).toList();
});

final categoryCountsProvider = FutureProvider<Map<String, int>>((ref) async {
  ref.watch(repositoriesProvider);
  return ref.watch(appDatabaseProvider).getCategoryCounts();
});
