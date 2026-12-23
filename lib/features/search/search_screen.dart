import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_card.dart';
import '../../shared/components/empty_state.dart';
import '../home/home_providers.dart';

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(
  SearchQueryNotifier.new,
);

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';
  void setQuery(String q) => state = q;
}

final searchHistoryProvider = StreamProvider<List<String>>((ref) {
  return ref.watch(appDatabaseProvider).watchSearchHistory();
});

final searchResultsProvider = FutureProvider<List<StoreApp>>((ref) async {
  final q = ref.watch(searchQueryProvider).trim();
  if (q.isEmpty) return const [];
  final rows = await ref.watch(appDatabaseProvider).queryApps(
        search: q,
        limit: 120,
      );
  return rows.map(StoreApp.fromDb).toList();
});

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    final current = ref.read(searchQueryProvider);
    _controller.text = current;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 220), () {
      if (mounted) {
        ref.read(searchQueryProvider.notifier).setQuery(value);
      }
    });
    setState(() {});
  }

  void _submit(String value) {
    final trimmed = value.trim();
    _debounce?.cancel();
    ref.read(searchQueryProvider.notifier).setQuery(trimmed);
    if (trimmed.isNotEmpty) {
      ref.read(appDatabaseProvider).addSearchQuery(trimmed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final query = ref.watch(searchQueryProvider).trim();
    final resultsAsync = ref.watch(searchResultsProvider);
    final historyAsync = ref.watch(searchHistoryProvider);
    final categories =
        ref.watch(categoryCountsProvider).value?.keys.take(10).toList() ??
            const [];

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.only(right: 12),
          child: TextField(
            controller: _controller,
            autofocus: true,
            textInputAction: TextInputAction.search,
            onChanged: _onChanged,
            onSubmitted: _submit,
            decoration: InputDecoration(
              hintText: 'Search apps, packages, developers…',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _controller.clear();
                        _submit('');
                        setState(() {});
                      },
                    )
                  : null,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              fillColor: Colors.transparent,
            ),
          ),
        ),
      ),
      body: query.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(16),
              children: [
                historyAsync.when(
                  loading: () => const SizedBox.shrink(),
                  error: (_, __) => const SizedBox.shrink(),
                  data: (history) {
                    if (history.isEmpty) return const SizedBox.shrink();
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Recent searches',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () => ref
                                  .read(appDatabaseProvider)
                                  .clearSearchHistory(),
                              child: const Text('Clear'),
                            ),
                          ],
                        ),
                        ...history.map(
                          (item) => ListTile(
                            leading: Icon(
                              Icons.history_rounded,
                              color: scheme.onSurfaceVariant,
                            ),
                            title: Text(item),
                            trailing: IconButton(
                              icon: const Icon(Icons.close_rounded, size: 18),
                              onPressed: () => ref
                                  .read(appDatabaseProvider)
                                  .removeSearchQuery(item),
                            ),
                            onTap: () {
                              _controller.text = item;
                              _submit(item);
                            },
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                    );
                  },
                ),
                if (categories.isNotEmpty) ...[
                  Text(
                    'Browse by category',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: categories
                        .map(
                          (cat) => ActionChip(
                            label: Text(cat),
                            onPressed: () {
                              _controller.text = cat;
                              _submit(cat);
                            },
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            )
          : resultsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (apps) {
                if (apps.isEmpty) {
                  return EmptyStateView(
                    icon: Icons.search_off_rounded,
                    title: 'No results for "$query"',
                    message:
                        'Try searching by app name, developer, package ID, or sync repositories.',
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
                      onTap: () {
                        ref.read(appDatabaseProvider).addSearchQuery(query);
                        context.push(
                          '/app/${Uri.encodeComponent(app.packageName)}',
                        );
                      },
                    );
                  },
                );
              },
            ),
    );
  }
}
