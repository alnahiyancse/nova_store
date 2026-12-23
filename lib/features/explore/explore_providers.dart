import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';

class ExploreFilterNotifier extends Notifier<ExploreFilterState> {
  @override
  ExploreFilterState build() => const ExploreFilterState();

  void setCategory(String category) {
    state = state.copyWith(category: category);
  }

  void setRepoId(String? repoId) {
    if (repoId == null || repoId.isEmpty) {
      state = state.copyWith(clearRepo: true);
    } else {
      state = state.copyWith(repoId: repoId);
    }
  }

  void setSort(SortOption sort) {
    state = state.copyWith(sortBy: sort);
  }

  void setOnlyWithSource(bool value) {
    state = state.copyWith(onlyWithSource: value);
  }

  void setHideAntiFeatures(bool value) {
    state = state.copyWith(hideAntiFeatures: value);
  }

  void reset() {
    state = const ExploreFilterState();
  }
}

final exploreFilterProvider =
    NotifierProvider<ExploreFilterNotifier, ExploreFilterState>(
  ExploreFilterNotifier.new,
);

final exploreAppsProvider = FutureProvider<List<StoreApp>>((ref) async {
  ref.watch(repositoriesProvider);
  final filter = ref.watch(exploreFilterProvider);
  final rows = await ref.watch(appDatabaseProvider).queryApps(
        category: filter.category == 'All' ? null : filter.category,
        repoId: filter.repoId,
        sortBy: filter.sortBy.dbKey,
        onlyWithSource: filter.onlyWithSource,
        hideAntiFeatures: filter.hideAntiFeatures,
        limit: 250,
      );
  return rows.map(StoreApp.fromDb).toList();
});
