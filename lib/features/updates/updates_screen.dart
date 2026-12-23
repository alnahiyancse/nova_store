import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/formatters.dart';
import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_icon.dart';
import '../../shared/components/empty_state.dart';
import '../../shared/components/liquid_glass.dart';

class UpdatesScreen extends ConsumerWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final platform = ref.watch(androidPlatformProvider);
    final updatesAsync = ref.watch(availableUpdatesProvider);
    final syncState = ref.watch(syncControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Updates'),
        actions: [
          IconButton(
            tooltip: 'Check for updates',
            onPressed: syncState.isSyncing
                ? null
                : () async {
                    await ref.read(syncControllerProvider.notifier).syncAll();
                    ref.invalidate(installedAppsProvider);
                    ref.invalidate(availableUpdatesProvider);
                  },
            icon: syncState.isSyncing
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(syncControllerProvider.notifier).syncAll();
          ref.invalidate(installedAppsProvider);
          ref.invalidate(availableUpdatesProvider);
        },
        child: updatesAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => EmptyStateView(
            icon: Icons.error_outline_rounded,
            title: 'Could not check updates',
            message: e.toString(),
          ),
          data: (candidates) {
            if (!platform.isAndroid) {
              return const EmptyStateView(
                icon: Icons.android_rounded,
                title: 'Android device required',
                message:
                    'Installed app detection and automatic updates use Android PackageManager and PackageInstaller APIs.',
              );
            }

            final active = candidates.where((c) => !c.isIgnored).toList();
            final ignored = candidates.where((c) => c.isIgnored).toList();

            if (active.isEmpty && ignored.isEmpty) {
              return EmptyStateView(
                icon: Icons.check_circle_outline_rounded,
                title: 'All apps are up to date',
                message:
                    'Pull down to refresh your F-Droid and IzzyOnDroid repositories and re-check installed apps.',
                actionLabel: 'Check Now',
                onAction: () async {
                  await ref.read(syncControllerProvider.notifier).syncAll();
                  ref.invalidate(installedAppsProvider);
                  ref.invalidate(availableUpdatesProvider);
                },
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (active.isNotEmpty) ...[
                  Row(
                    children: [
                      Text(
                        '${active.length} update${active.length == 1 ? '' : 's'} available',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      FilledButton.icon(
                        onPressed: () {
                          final dm = ref.read(downloadManagerProvider);
                          for (final c in active) {
                            if (c.targetVersion != null) {
                              dm.enqueueInstall(
                                app: c.availableApp,
                                version: c.targetVersion!,
                              );
                            }
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Queued ${active.length} updates. Confirm each in Android installer.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.system_update_rounded, size: 17),
                        label: const Text('Update all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...active.map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _UpdateCard(candidate: c),
                    ),
                  ),
                ],
                if (ignored.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  Text(
                    'Ignored (${ignored.length})',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...ignored.map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _UpdateCard(candidate: c, isIgnored: true),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _UpdateCard extends ConsumerWidget {
  const _UpdateCard({required this.candidate, this.isIgnored = false});

  final UpdateCandidate candidate;
  final bool isIgnored;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final app = candidate.availableApp;
    final inst = candidate.installed;

    return GlassCard(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => context.push(
          '/app/${Uri.encodeComponent(app.packageName)}',
        ),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppIcon(
                    name: app.name,
                    iconUrl: app.iconUrl,
                    iconBytes: inst.iconBytes,
                    size: 48,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          app.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'v${inst.versionName} → v${app.latestVersionName}  •  ${Formatters.bytes(app.latestSizeBytes)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          app.repoName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isIgnored)
                    TextButton(
                      onPressed: () => ref
                          .read(appDatabaseProvider)
                          .unignoreUpdate(app.packageName),
                      child: const Text('Restore'),
                    )
                  else ...[
                    IconButton(
                      tooltip: 'Ignore this version',
                      onPressed: () => ref
                          .read(appDatabaseProvider)
                          .ignoreUpdate(app.packageName, app.latestVersionCode),
                      icon: const Icon(Icons.visibility_off_outlined, size: 20),
                    ),
                    FilledButton(
                      onPressed: candidate.targetVersion == null
                          ? null
                          : () {
                              ref.read(downloadManagerProvider).enqueueInstall(
                                    app: app,
                                    version: candidate.targetVersion!,
                                  );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Downloading ${app.name} v${app.latestVersionName}…',
                                  ),
                                ),
                              );
                            },
                      child: const Text('Update'),
                    ),
                  ],
                ],
              ),
              if (app.changelog != null && app.changelog!.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  app.changelog!,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
