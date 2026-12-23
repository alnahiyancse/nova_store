import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/utils/formatters.dart';
import '../../data/repositories/store_providers.dart';
import '../../data/services/background_sync_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final themeSettings = ref.watch(themeSettingsProvider);
    final reposAsync = ref.watch(repositoriesProvider);
    final prefs = ref.watch(sharedPreferencesProvider);
    final syncState = ref.watch(syncControllerProvider);

    final autoSync = prefs.getBool(AppConstants.prefAutoSyncEnabled) ?? true;
    final wifiOnly = prefs.getBool(AppConstants.prefWifiOnly) ?? true;
    final verifySigs = prefs.getBool(AppConstants.prefVerifySignatures) ?? true;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 36),
        children: [
          // ---------------- Repositories ----------------
          _SectionTitle(
            title: 'Repositories',
            trailing: TextButton.icon(
              onPressed: () => _showAddRepoDialog(context),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Add repo'),
            ),
          ),
          reposAsync.when(
            loading: () => const LinearProgressIndicator(),
            error: (e, _) => Text('Error: $e'),
            data: (repos) => Card(
              child: Column(
                children: [
                  for (var i = 0; i < repos.length; i++) ...[
                    if (i > 0) const Divider(indent: 16, endIndent: 16),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 4,
                      ),
                      leading: Icon(
                        repos[i].lastSyncStatus == 'ok'
                            ? Icons.verified_user_rounded
                            : repos[i].lastSyncStatus == 'error'
                                ? Icons.error_outline_rounded
                                : Icons.dns_outlined,
                        color: repos[i].lastSyncStatus == 'ok'
                            ? scheme.primary
                            : repos[i].lastSyncStatus == 'error'
                                ? scheme.error
                                : scheme.onSurfaceVariant,
                      ),
                      title: Text(
                        repos[i].name,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            repos[i].url,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            repos[i].lastSyncStatus == 'error'
                                ? 'Error: ${repos[i].lastSyncError ?? "Sync failed"}'
                                : '${repos[i].appCount} apps • Synced ${Formatters.relativeTime(repos[i].lastSyncedAt)}',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: repos[i].lastSyncStatus == 'error'
                                  ? scheme.error
                                  : scheme.onSurfaceVariant,
                            ),
                          ),
                          if (repos[i].verifiedFingerprint != null ||
                              repos[i].fingerprint != null)
                            Text(
                              'SHA-256: ${Formatters.formatFingerprint(repos[i].verifiedFingerprint ?? repos[i].fingerprint).substring(0, 19)}…',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontFamily: 'monospace',
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Refresh repository',
                            onPressed: syncState.isSyncing
                                ? null
                                : () => ref
                                    .read(syncControllerProvider.notifier)
                                    .syncOne(repos[i]),
                            icon: const Icon(Icons.sync_rounded, size: 20),
                          ),
                          Switch(
                            value: repos[i].enabled,
                            onChanged: (val) => ref
                                .read(appDatabaseProvider)
                                .setRepositoryEnabled(repos[i].id, val),
                          ),
                        ],
                      ),
                      onLongPress: repos[i].isDefault
                          ? null
                          : () => _confirmDeleteRepo(context, repos[i].id, repos[i].name),
                    ),
                  ],
                ],
              ),
            ),
          ),

          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: syncState.isSyncing
                  ? null
                  : () => ref
                      .read(syncControllerProvider.notifier)
                      .syncAll(force: true),
              icon: syncState.isSyncing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.sync_rounded, size: 18),
              label: Text(
                syncState.isSyncing
                    ? 'Syncing ${syncState.currentRepo ?? ""}…'
                    : 'Sync all enabled repositories',
              ),
            ),
          ),

          // ---------------- Appearance ----------------
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Appearance'),
          Card(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Theme mode',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: SegmentedButton<ThemeMode>(
                          segments: const [
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text('System'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text('Light'),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text('Dark'),
                            ),
                          ],
                          selected: {themeSettings.mode},
                          onSelectionChanged: (s) => ref
                              .read(themeSettingsProvider.notifier)
                              .setThemeMode(s.first),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(indent: 16, endIndent: 16),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Surface style',
                        style: theme.textTheme.labelLarge,
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: AppThemeVariant.values.map((v) {
                          return ChoiceChip(
                            label: Text(v.label),
                            selected: themeSettings.variant == v,
                            onSelected: (_) => ref
                                .read(themeSettingsProvider.notifier)
                                .setThemeVariant(v),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile(
                  title: const Text('Dynamic color (Material You)'),
                  subtitle: const Text(
                    'Match accent palette with your Android wallpaper',
                  ),
                  value: themeSettings.useDynamicColor,
                  onChanged: (v) => ref
                      .read(themeSettingsProvider.notifier)
                      .setUseDynamicColor(v),
                ),
              ],
            ),
          ),

          // ---------------- Synchronization & Security ----------------
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Sync & Security'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Background repository sync'),
                  subtitle: const Text(
                    'Periodically refresh metadata via WorkManager',
                  ),
                  value: autoSync,
                  onChanged: (v) async {
                    await prefs.setBool(AppConstants.prefAutoSyncEnabled, v);
                    await BackgroundSyncService.schedulePeriodicSync(
                      enabled: v,
                      wifiOnly: wifiOnly,
                    );
                    setState(() {});
                  },
                ),
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile(
                  title: const Text('Sync on Wi-Fi only'),
                  subtitle: const Text('Avoid mobile data for index downloads'),
                  value: wifiOnly,
                  onChanged: (v) async {
                    await prefs.setBool(AppConstants.prefWifiOnly, v);
                    await BackgroundSyncService.schedulePeriodicSync(
                      enabled: autoSync,
                      wifiOnly: v,
                    );
                    setState(() {});
                  },
                ),
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile(
                  title: const Text('Verify repository signatures'),
                  subtitle: const Text(
                    'Validate JAR signatures & SHA-256 certificate fingerprints',
                  ),
                  value: verifySigs,
                  onChanged: (v) async {
                    await prefs.setBool(AppConstants.prefVerifySignatures, v);
                    setState(() {});
                  },
                ),
              ],
            ),
          ),

          // ---------------- Shortcuts ----------------
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Library'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.download_rounded),
                  title: const Text('Downloads queue'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/downloads'),
                ),
                const Divider(indent: 52),
                ListTile(
                  leading: const Icon(Icons.favorite_outline_rounded),
                  title: const Text('Favorites'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/favorites'),
                ),
              ],
            ),
          ),

          // ---------------- About ----------------
          const SizedBox(height: 20),
          const _SectionTitle(title: 'About'),
          const Card(
            child: ListTile(
              leading: Icon(Icons.auto_awesome_rounded),
              title: Text(AppConstants.appName),
              subtitle: Text(
                'Open-source Android app marketplace built with Flutter, Material 3, Riverpod, GoRouter, Drift & native PackageInstaller.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddRepoDialog(BuildContext context) async {
    final urlCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final fpCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add repository'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: urlCtrl,
                decoration: const InputDecoration(
                  labelText: 'Repository URL',
                  hintText: 'https://example.org/fdroid/repo',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Display name (optional)',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: fpCtrl,
                decoration: const InputDecoration(
                  labelText: 'SHA-256 fingerprint (optional)',
                  hintText: 'For certificate pinning',
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              try {
                final repo = await ref
                    .read(repoSyncServiceProvider)
                    .addCustomRepository(
                      rawUrl: urlCtrl.text,
                      name: nameCtrl.text,
                      fingerprint: fpCtrl.text,
                    );
                if (ctx.mounted) Navigator.pop(ctx);
                ref.read(syncControllerProvider.notifier).syncOne(repo);
              } catch (e) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    SnackBar(content: Text(e.toString())),
                  );
                }
              }
            },
            child: const Text('Add & Sync'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDeleteRepo(
    BuildContext context,
    String id,
    String name,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Remove $name?'),
        content: const Text(
          'This will remove the repository and all cached metadata from it.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await ref.read(appDatabaseProvider).deleteRepositoryById(id);
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Row(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const Spacer(),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
