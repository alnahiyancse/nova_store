import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_icon.dart';
import '../../shared/components/empty_state.dart';

class InstalledScreen extends ConsumerStatefulWidget {
  const InstalledScreen({super.key});

  @override
  ConsumerState<InstalledScreen> createState() => _InstalledScreenState();
}

class _InstalledScreenState extends ConsumerState<InstalledScreen> {
  String _filter = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final platform = ref.watch(androidPlatformProvider);
    final installedAsync = ref.watch(installedAppsProvider);
    final updates = ref.watch(availableUpdatesProvider).value ?? const [];
    final updatablePkgs = {for (final u in updates) u.installed.packageName};

    return Scaffold(
      appBar: AppBar(
        title: const Text('Installed'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: () {
              ref.invalidate(installedAppsProvider);
              ref.invalidate(availableUpdatesProvider);
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          if (platform.isAndroid)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: TextField(
                onChanged: (v) => setState(() => _filter = v.trim().toLowerCase()),
                decoration: const InputDecoration(
                  hintText: 'Filter installed apps…',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
            ),
          Expanded(
            child: installedAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => EmptyStateView(
                icon: Icons.error_outline_rounded,
                title: 'Failed to inspect apps',
                message: e.toString(),
              ),
              data: (apps) {
                if (!platform.isAndroid) {
                  return const EmptyStateView(
                    icon: Icons.phone_android_rounded,
                    title: 'Available on Android',
                    message:
                        'Install the Nova Store APK on an Android device to view installed apps, launch them, open settings, or uninstall.',
                  );
                }

                final filtered = _filter.isEmpty
                    ? apps
                    : apps
                        .where(
                          (a) =>
                              a.appName.toLowerCase().contains(_filter) ||
                              a.packageName.toLowerCase().contains(_filter),
                        )
                        .toList();

                if (filtered.isEmpty) {
                  return const EmptyStateView(
                    icon: Icons.apps_outage_rounded,
                    title: 'No installed apps found',
                    message: 'Try clearing the filter text.',
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    ref.invalidate(installedAppsProvider);
                    ref.invalidate(availableUpdatesProvider);
                  },
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                        const Divider(indent: 84, endIndent: 16),
                    itemBuilder: (_, i) {
                      final app = filtered[i];
                      final hasUpdate = updatablePkgs.contains(app.packageName);

                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        leading: AppIcon(
                          name: app.appName,
                          iconBytes: app.iconBytes,
                          size: 48,
                        ),
                        title: Row(
                          children: [
                            Flexible(
                              child: Text(
                                app.appName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (hasUpdate) ...[
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Update',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: scheme.onPrimaryContainer,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        subtitle: Text(
                          'v${app.versionName} • ${app.packageName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        onTap: () => context.push(
                          '/app/${Uri.encodeComponent(app.packageName)}',
                        ),
                        trailing: PopupMenuButton<String>(
                          onSelected: (action) {
                            final p = ref.read(androidPlatformProvider);
                            switch (action) {
                              case 'open':
                                p.launchApp(app.packageName);
                                break;
                              case 'settings':
                                p.openAppSettings(app.packageName);
                                break;
                              case 'uninstall':
                                p.uninstallApp(app.packageName);
                                break;
                              case 'details':
                                context.push(
                                  '/app/${Uri.encodeComponent(app.packageName)}',
                                );
                                break;
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'open',
                              child: Text('Launch app'),
                            ),
                            PopupMenuItem(
                              value: 'details',
                              child: Text('View in store'),
                            ),
                            PopupMenuItem(
                              value: 'settings',
                              child: Text('App settings'),
                            ),
                            PopupMenuItem(
                              value: 'uninstall',
                              child: Text('Uninstall'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
