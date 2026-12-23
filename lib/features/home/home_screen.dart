import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/theme_provider.dart';
import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_card.dart';
import '../../shared/components/empty_state.dart';
import '../../shared/components/liquid_glass.dart';
import '../../shared/components/skeleton_loader.dart';
import '../explore/explore_providers.dart';
import 'home_providers.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final syncState = ref.watch(syncControllerProvider);
    final totalCountAsync = ref.watch(totalAppCountProvider);
    final totalCount = totalCountAsync.value ?? 0;

    final downloads = ref.watch(downloadsStreamProvider).value ?? const [];
    final activeDownloadsCount = downloads
        .where((d) => DownloadStatus.fromString(d.status).isActive)
        .length;

    final featuredAsync = ref.watch(featuredAppsProvider);
    final updatedAsync = ref.watch(recentlyUpdatedAppsProvider);
    final addedAsync = ref.watch(recentlyAddedAppsProvider);
    final categoriesAsync = ref.watch(categoryCountsProvider);

    final isGlass = ref.watch(themeSettingsProvider).isLiquidGlass;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: scheme.primary,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                Icons.auto_awesome_rounded,
                size: 19,
                color: scheme.onPrimary,
              ),
            ),
            const SizedBox(width: 10),
            const Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            onPressed: () => context.push('/favorites'),
            icon: const Icon(Icons.favorite_outline_rounded),
          ),
          IconButton(
            tooltip: 'Downloads',
            onPressed: () => context.push('/downloads'),
            icon: Badge(
              isLabelVisible: activeDownloadsCount > 0,
              label: Text('$activeDownloadsCount'),
              child: const Icon(Icons.download_rounded),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(syncControllerProvider.notifier).syncAll(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Search bar CTA (frosted BackdropFilter in Liquid Glass mode)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: isGlass
                    ? LiquidGlassSurface(
                        borderRadius: 20,
                        blurMultiplier: 0.9,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 13,
                        ),
                        onTap: () => context.push('/search'),
                        child: Row(
                          children: [
                            Icon(
                              Icons.search_rounded,
                              color: scheme.onSurfaceVariant,
                              size: 21,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                totalCount > 0
                                    ? 'Search $totalCount open-source apps…'
                                    : 'Search apps, packages, developers…',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.tune_rounded,
                              color: scheme.onSurfaceVariant,
                              size: 19,
                            ),
                          ],
                        ),
                      )
                    : InkWell(
                        onTap: () => context.push('/search'),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 13,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color:
                                  scheme.outlineVariant.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search_rounded,
                                color: scheme.onSurfaceVariant,
                                size: 21,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  totalCount > 0
                                      ? 'Search $totalCount open-source apps…'
                                      : 'Search apps, packages, developers…',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.tune_rounded,
                                color: scheme.onSurfaceVariant,
                                size: 19,
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ),

            // Live sync progress banner
            if (syncState.isSyncing)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: GlassCard(
                    useBackdropBlur: true,
                    color: scheme.primaryContainer.withValues(alpha: 0.45),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2.2),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  syncState.currentRepo != null
                                      ? 'Syncing ${syncState.currentRepo}'
                                      : 'Synchronizing repositories',
                                  style: theme.textTheme.labelLarge,
                                ),
                                if (syncState.statusMessage != null)
                                  Text(
                                    syncState.statusMessage!,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

            // Empty catalog state — triggers real F-Droid + IzzyOnDroid sync
            if (totalCount == 0 && !syncState.isSyncing)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateView(
                  icon: Icons.cloud_download_outlined,
                  title: 'Welcome to Nova Store',
                  message:
                      'Synchronize F-Droid and IzzyOnDroid to browse thousands of verified open-source Android apps offline.',
                  actionLabel: 'Sync Repositories',
                  actionIcon: Icons.sync_rounded,
                  onAction: () => ref
                      .read(syncControllerProvider.notifier)
                      .syncAll(force: true),
                ),
              )
            else ...[
              // Featured Carousel
              _SectionHeader(
                title: 'Featured',
                actionLabel: 'Explore',
                onAction: () => context.go('/explore'),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 224,
                  child: featuredAsync.when(
                    loading: () => ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: 3,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, __) => const SkeletonBox(
                        width: 290,
                        height: 220,
                        borderRadius: 20,
                      ),
                    ),
                    error: (e, _) => Center(child: Text('Error: $e')),
                    data: (apps) => ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: apps.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, i) {
                        final app = apps[i];
                        return FeaturedAppCard(
                          app: app,
                          onTap: () => context.push(
                            '/app/${Uri.encodeComponent(app.packageName)}',
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Categories quick chips
              _SectionHeader(
                title: 'Categories',
                actionLabel: 'All',
                onAction: () => context.go('/explore'),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 44,
                  child: categoriesAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                    data: (counts) {
                      final cats = counts.keys.isNotEmpty
                          ? counts.keys.take(16).toList()
                          : AppConstants.featuredCategories;
                      return ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: cats.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (_, i) {
                          final cat = cats[i];
                          return ActionChip(
                            label: Text(cat),
                            onPressed: () {
                              ref
                                  .read(exploreFilterProvider.notifier)
                                  .setCategory(cat);
                              context.go('/explore');
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),

              // Recently Updated horizontal strip
              _SectionHeader(
                title: 'Recently updated',
                actionLabel: 'See all',
                onAction: () {
                  ref
                      .read(exploreFilterProvider.notifier)
                      .setSort(SortOption.updated);
                  context.go('/explore');
                },
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 138,
                  child: updatedAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => Center(child: Text('Error: $e')),
                    data: (apps) => ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      itemCount: apps.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 4),
                      itemBuilder: (_, i) {
                        final app = apps[i];
                        return CompactAppCard(
                          app: app,
                          onTap: () => context.push(
                            '/app/${Uri.encodeComponent(app.packageName)}',
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Recently Added horizontal strip
              _SectionHeader(
                title: 'Recently added',
                actionLabel: 'See all',
                onAction: () {
                  ref
                      .read(exploreFilterProvider.notifier)
                      .setSort(SortOption.added);
                  context.go('/explore');
                },
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 138,
                  child: addedAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (e, _) => Center(child: Text('Error: $e')),
                    data: (apps) => ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      itemCount: apps.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 4),
                      itemBuilder: (_, i) {
                        final app = apps[i];
                        return CompactAppCard(
                          app: app,
                          onTap: () => context.push(
                            '/app/${Uri.encodeComponent(app.packageName)}',
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Open-Source Highlights list
              const _SectionHeader(title: 'Discover open-source'),
              updatedAsync.when(
                loading: () => const SliverToBoxAdapter(
                  child: AppListSkeleton(count: 5),
                ),
                error: (e, _) => SliverToBoxAdapter(
                  child: Center(child: Text('Error: $e')),
                ),
                data: (apps) => SliverList.separated(
                  itemCount: apps.take(10).length,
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
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: isGlass ? 108 : 24)),
            ],
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 12, 10),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (actionLabel != null && onAction != null)
              TextButton(
                onPressed: onAction,
                child: Text(actionLabel!),
              ),
          ],
        ),
      ),
    );
  }
}
