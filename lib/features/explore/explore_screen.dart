import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_card.dart';
import '../../shared/components/empty_state.dart';
import '../../shared/components/liquid_glass.dart';
import '../../shared/components/skeleton_loader.dart';
import '../home/home_providers.dart';
import 'explore_providers.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(exploreFilterProvider);
    final appsAsync = ref.watch(exploreAppsProvider);
    final repos = ref.watch(repositoriesProvider).value ?? const [];
    final categories =
        ref.watch(categoryCountsProvider).value?.keys.toList() ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () => context.push('/search'),
            icon: const Icon(Icons.search_rounded),
          ),
          IconButton(
            tooltip: 'Filters',
            onPressed: () => _showFilterSheet(context, ref),
            icon: Badge(
              isLabelVisible: filter.activeFilterCount > 0,
              label: Text('${filter.activeFilterCount}'),
              child: const Icon(Icons.tune_rounded),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          // Repository filter + sort bar
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                ChoiceChip(
                  label: const Text('All repos'),
                  selected: filter.repoId == null,
                  onSelected: (_) =>
                      ref.read(exploreFilterProvider.notifier).setRepoId(null),
                ),
                const SizedBox(width: 8),
                ...repos.where((r) => r.enabled).map(
                      (r) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(r.name),
                          selected: filter.repoId == r.id,
                          onSelected: (_) => ref
                              .read(exploreFilterProvider.notifier)
                              .setRepoId(r.id),
                        ),
                      ),
                    ),
                PopupMenuButton<SortOption>(
                  tooltip: 'Sort',
                  initialValue: filter.sortBy,
                  onSelected: (sort) =>
                      ref.read(exploreFilterProvider.notifier).setSort(sort),
                  itemBuilder: (_) => SortOption.values
                      .map(
                        (s) => PopupMenuItem(value: s, child: Text(s.label)),
                      )
                      .toList(),
                  child: Chip(
                    avatar: const Icon(Icons.sort_rounded, size: 17),
                    label: Text(filter.sortBy.label),
                  ),
                ),
              ],
            ),
          ),

          // Category chips row
          if (categories.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 4),
              child: SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: categories.length + 1,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final cat = i == 0 ? 'All' : categories[i - 1];
                    return FilterChip(
                      label: Text(cat),
                      selected: filter.category == cat,
                      onSelected: (_) => ref
                          .read(exploreFilterProvider.notifier)
                          .setCategory(cat),
                    );
                  },
                ),
              ),
            ),

          const Divider(height: 1),

          // Catalog list
          Expanded(
            child: appsAsync.when(
              loading: () => const AppListSkeleton(count: 10),
              error: (e, _) => EmptyStateView(
                icon: Icons.error_outline_rounded,
                title: 'Failed to load catalog',
                message: e.toString(),
              ),
              data: (apps) {
                if (apps.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.filter_alt_off_outlined,
                    title: 'No matching applications',
                    message: filter.activeFilterCount > 0
                        ? 'Try clearing some filters or choosing another category.'
                        : 'Sync your repositories to populate the catalog.',
                    actionLabel:
                        filter.activeFilterCount > 0 ? 'Clear Filters' : 'Sync',
                    onAction: () {
                      if (filter.activeFilterCount > 0) {
                        ref.read(exploreFilterProvider.notifier).reset();
                      } else {
                        ref.read(syncControllerProvider.notifier).syncAll();
                      }
                    },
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
          ),
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context, WidgetRef ref) {
    showGlassModalBottomSheet<void>(
      context: context,
      ref: ref,
      builder: (ctx) {
        return Consumer(
          builder: (_, sheetRef, __) {
            final f = sheetRef.watch(exploreFilterProvider);
            final notifier = sheetRef.read(exploreFilterProvider.notifier);
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Advanced Filters',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: notifier.reset,
                          child: const Text('Reset'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      title: const Text('Only apps with source code link'),
                      subtitle: const Text('Filter verified source repositories'),
                      value: f.onlyWithSource,
                      onChanged: notifier.setOnlyWithSource,
                    ),
                    SwitchListTile(
                      title: const Text('Hide apps with anti-features'),
                      subtitle: const Text(
                        'Exclude apps flagged for tracking, ads, or non-free deps',
                      ),
                      value: f.hideAntiFeatures,
                      onChanged: notifier.setHideAntiFeatures,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Apply'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
