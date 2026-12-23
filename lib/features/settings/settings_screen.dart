import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/font_manager.dart';
import '../../core/theme/theme_provider.dart';
import '../../core/utils/formatters.dart';
import '../../data/repositories/store_providers.dart';
import '../../data/services/background_sync_service.dart';
import '../../shared/components/liquid_glass.dart';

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
    final themeNotifier = ref.read(themeSettingsProvider.notifier);
    final reposAsync = ref.watch(repositoriesProvider);
    final prefs = ref.watch(sharedPreferencesProvider);
    final syncState = ref.watch(syncControllerProvider);

    final autoSync = prefs.getBool(AppConstants.prefAutoSyncEnabled) ?? true;
    final wifiOnly = prefs.getBool(AppConstants.prefWifiOnly) ?? true;
    final verifySigs = prefs.getBool(AppConstants.prefVerifySignatures) ?? true;
    final isGlass = themeSettings.isLiquidGlass;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16, 8, 16, isGlass ? 112 : 36),
        children: [
          // ---------------- Appearance & Liquid Glass ----------------
          const _SectionTitle(title: 'Appearance'),
          GlassCard(
            useBackdropBlur: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Theme', style: theme.textTheme.labelLarge),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: AppThemeOption.values.map((opt) {
                          final selected = themeSettings.option == opt;
                          final icon = switch (opt) {
                            AppThemeOption.system => Icons.brightness_auto_rounded,
                            AppThemeOption.light => Icons.light_mode_rounded,
                            AppThemeOption.dark => Icons.dark_mode_rounded,
                            AppThemeOption.liquidGlass => Icons.blur_on_rounded,
                          };
                          return ChoiceChip(
                            avatar: Icon(icon, size: 17),
                            label: Text(opt.label),
                            selected: selected,
                            onSelected: (_) => themeNotifier.setThemeOption(opt),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        themeSettings.option.description,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                // Live Liquid Glass Customization Panel
                AnimatedCrossFade(
                  duration: const Duration(milliseconds: 280),
                  crossFadeState: isGlass
                      ? CrossFadeState.showFirst
                      : CrossFadeState.showSecond,
                  secondChild: const SizedBox.shrink(),
                  firstChild: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(indent: 16, endIndent: 16),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.auto_fix_high_rounded,
                                  size: 18,
                                  color: scheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Liquid Glass Customization',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: scheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            _SliderRow(
                              label: 'Glass transparency',
                              valueLabel:
                                  '${(themeSettings.glass.opacity * 100).round()}%',
                              value: themeSettings.glass.opacity,
                              min: 0.10,
                              max: 0.65,
                              onChanged: themeNotifier.setGlassOpacity,
                            ),
                            _SliderRow(
                              label: 'Blur intensity',
                              valueLabel:
                                  '${themeSettings.glass.blurSigma.round()} px',
                              value: themeSettings.glass.blurSigma,
                              min: 0,
                              max: 28,
                              onChanged: themeNotifier.setGlassBlur,
                            ),
                            _SliderRow(
                              label: 'Glass brightness',
                              valueLabel: themeSettings.glass.isLightGlass
                                  ? 'Light Frosted'
                                  : 'Dark Smoked',
                              value: themeSettings.glass.brightness,
                              min: 0.0,
                              max: 1.0,
                              onChanged: themeNotifier.setGlassBrightness,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Background appearance',
                              style: theme.textTheme.labelMedium,
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children:
                                  GlassBackgroundPreset.values.map((preset) {
                                final active =
                                    themeSettings.glass.backgroundPreset ==
                                        preset;
                                final swatch =
                                    themeSettings.glass.isLightGlass
                                        ? preset.lightColors()
                                        : preset.colors;
                                return ChoiceChip(
                                  avatar: Container(
                                    width: 16,
                                    height: 16,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(colors: swatch),
                                      border: Border.all(
                                        color: Colors.white
                                            .withValues(alpha: 0.7),
                                      ),
                                    ),
                                  ),
                                  label: Text(preset.label),
                                  selected: active,
                                  onSelected: (_) => themeNotifier
                                      .setGlassBackgroundPreset(preset),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                if (!isGlass) ...[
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
                              onSelected: (_) =>
                                  themeNotifier.setThemeVariant(v),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],
                const Divider(indent: 16, endIndent: 16),
                SwitchListTile(
                  title: const Text('Dynamic color (Material You)'),
                  subtitle: const Text(
                    'Match accent palette with your Android wallpaper',
                  ),
                  value: themeSettings.useDynamicColor,
                  onChanged: themeNotifier.setUseDynamicColor,
                ),
                const Divider(indent: 16, endIndent: 16),
                Consumer(
                  builder: (_, cRef, _) {
                    final font = cRef.watch(fontManagerProvider);
                    return ListTile(
                      leading: const Icon(Icons.font_download_outlined),
                      title: const Text('Typography & Fonts'),
                      subtitle: Text(
                        '${font.activeDisplayName} • ${(font.customization.sizeScale * 100).round()}% scale',
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => context.push('/settings/typography'),
                    );
                  },
                ),
              ],
            ),
          ),

          // ---------------- Repositories ----------------
          const SizedBox(height: 20),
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
            data: (repos) => GlassCard(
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
                          : () => _confirmDeleteRepo(
                                context,
                                repos[i].id,
                                repos[i].name,
                              ),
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

          // ---------------- Synchronization & Security ----------------
          const SizedBox(height: 20),
          const _SectionTitle(title: 'Sync & Security'),
          GlassCard(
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
          GlassCard(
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
          const GlassCard(
            child: ListTile(
              leading: Icon(Icons.auto_awesome_rounded),
              title: Text(AppConstants.appName),
              subtitle: Text(
                'Open-source Android app marketplace built with Flutter, Material 3, Liquid Glass, Riverpod, GoRouter, Drift & native PackageInstaller.',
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

    await showGlassDialog<void>(
      context: context,
      ref: ref,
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
    final confirm = await showGlassDialog<bool>(
      context: context,
      ref: ref,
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

class _SliderRow extends StatelessWidget {
  const _SliderRow({
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  final String label;
  final String valueLabel;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: theme.textTheme.labelMedium),
            Text(
              valueLabel,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        Slider(
          value: value.clamp(min, max),
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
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
