import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/utils/formatters.dart';
import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_icon.dart';
import '../../shared/components/download_button.dart';
import '../../shared/components/empty_state.dart';
import '../../shared/components/liquid_glass.dart';

final appDetailsProvider =
    FutureProvider.family<AppDetailsBundle?, String>((ref, packageName) async {
  final db = ref.watch(appDatabaseProvider);
  final repos = await db.getAllRepositories();
  final repoMap = {for (final r in repos) r.id: r};

  final rows = await db.getAppsByPackage(packageName);
  if (rows.isEmpty) return null;

  final sources = rows.map(StoreApp.fromDb).toList();
  final versionRows = await db.getVersionsForPackage(packageName);
  final versions = versionRows
      .map(
        (v) => StoreAppVersion.fromDb(
          v,
          repoUrl: repoMap[v.repoId]?.url ?? '',
          repoName: repoMap[v.repoId]?.name ?? v.repoId,
        ),
      )
      .toList();

  final installedMap = ref.watch(installedAppsMapProvider);
  final favs = ref.watch(favoritePackagesProvider).value ?? const {};

  return AppDetailsBundle(
    primaryApp: sources.first,
    sources: sources,
    versions: versions,
    installedInfo: installedMap[packageName],
    isFavorite: favs.contains(packageName),
  );
});

class AppDetailsScreen extends ConsumerStatefulWidget {
  const AppDetailsScreen({super.key, required this.packageName});

  final String packageName;

  @override
  ConsumerState<AppDetailsScreen> createState() => _AppDetailsScreenState();
}

class _AppDetailsScreenState extends ConsumerState<AppDetailsScreen> {
  String? _selectedRepoId;
  bool _showAllVersions = false;
  bool _showPermissions = false;

  @override
  Widget build(BuildContext context) {
    final detailsAsync = ref.watch(appDetailsProvider(widget.packageName));
    final activeDownloads = ref.watch(activeDownloadByPackageProvider);
    final activeDownload = activeDownloads[widget.packageName];

    return detailsAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(),
        body: EmptyStateView(
          icon: Icons.error_outline_rounded,
          title: 'Could not load app',
          message: e.toString(),
        ),
      ),
      data: (bundle) {
        if (bundle == null) {
          return Scaffold(
            appBar: AppBar(),
            body: EmptyStateView(
              icon: Icons.apps_outage_rounded,
              title: 'App not found',
              message:
                  '${widget.packageName} is not in any currently enabled repository.',
            ),
          );
        }

        final theme = Theme.of(context);
        final scheme = theme.colorScheme;
        final activeApp = _selectedRepoId != null
            ? bundle.sources.firstWhere(
                (s) => s.repoId == _selectedRepoId,
                orElse: () => bundle.primaryApp,
              )
            : bundle.primaryApp;

        final repoVersions = bundle.versions
            .where((v) => v.repoId == activeApp.repoId)
            .toList()
          ..sort((a, b) => b.versionCode.compareTo(a.versionCode));
        final latestVersion =
            repoVersions.isNotEmpty ? repoVersions.first : null;

        final installed = bundle.installedInfo;
        final hasUpdate = installed != null &&
            activeApp.latestVersionCode > installed.versionCode;

        final dlStatus = activeDownload != null
            ? DownloadStatus.fromString(activeDownload.status)
            : null;

        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                tooltip: bundle.isFavorite
                    ? 'Remove from favorites'
                    : 'Add to favorites',
                onPressed: () => ref
                    .read(appDatabaseProvider)
                    .toggleFavorite(activeApp.packageName),
                icon: Icon(
                  bundle.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_outline_rounded,
                  color: bundle.isFavorite ? scheme.error : null,
                ),
              ),
              IconButton(
                tooltip: 'Share',
                onPressed: () => SharePlus.instance.share(
                  ShareParams(
                    text:
                        '${activeApp.name} (${activeApp.packageName})\n${activeApp.website ?? activeApp.sourceCode ?? ''}',
                    subject: activeApp.name,
                  ),
                ),
                icon: const Icon(Icons.share_outlined),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.only(bottom: 36),
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppIcon(
                      name: activeApp.name,
                      iconUrl: activeApp.iconUrl,
                      size: 76,
                      borderRadius: 20,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activeApp.name,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            activeApp.developer,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            activeApp.packageName,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                              fontFamily: 'monospace',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Primary actions
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 46,
                        child: SmartInstallButton(
                          isInstalled: installed != null,
                          hasUpdate: hasUpdate,
                          activeDownload: activeDownload,
                          onInstall: () {
                            if (latestVersion == null) {
                              _showSnack(context, 'No APK available to download.');
                              return;
                            }
                            ref
                                .read(downloadManagerProvider)
                                .enqueueInstall(
                                  app: activeApp,
                                  version: latestVersion,
                                );
                            _showSnack(
                              context,
                              'Downloading ${activeApp.name} v${latestVersion.versionName}…',
                            );
                          },
                          onOpen: () => ref
                              .read(androidPlatformProvider)
                              .launchApp(activeApp.packageName),
                          onCancel: () {
                            if (activeDownload != null) {
                              ref
                                  .read(downloadManagerProvider)
                                  .cancelDownload(activeDownload.id);
                            }
                          },
                          onRetry: () {
                            if (activeDownload != null) {
                              ref
                                  .read(downloadManagerProvider)
                                  .retryDownload(activeDownload);
                            }
                          },
                        ),
                      ),
                    ),
                    if (installed != null) ...[
                      const SizedBox(width: 10),
                      SizedBox(
                        height: 46,
                        child: OutlinedButton.icon(
                          onPressed: () => ref
                              .read(androidPlatformProvider)
                              .uninstallApp(activeApp.packageName),
                          icon: const Icon(Icons.delete_outline_rounded, size: 18),
                          label: const Text('Uninstall'),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Download progress bar card
              if (activeDownload != null &&
                  (dlStatus == DownloadStatus.downloading ||
                      dlStatus == DownloadStatus.verifying ||
                      dlStatus == DownloadStatus.installing ||
                      dlStatus == DownloadStatus.failed))
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                  child: GlassCard(
                    useBackdropBlur: true,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  dlStatus == DownloadStatus.downloading
                                      ? 'Downloading v${activeDownload.versionName}…'
                                      : dlStatus == DownloadStatus.verifying
                                          ? 'Verifying SHA-256 checksum…'
                                          : dlStatus == DownloadStatus.installing
                                              ? 'Launching PackageInstaller…'
                                              : (activeDownload.errorMessage ??
                                                  'Download failed'),
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: dlStatus == DownloadStatus.failed
                                        ? scheme.error
                                        : scheme.onSurface,
                                  ),
                                ),
                              ),
                              if (dlStatus == DownloadStatus.downloading)
                                Text(
                                  Formatters.speed(
                                    activeDownload.speedBytesPerSec,
                                  ),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                          if (dlStatus == DownloadStatus.downloading ||
                              dlStatus == DownloadStatus.verifying) ...[
                            const SizedBox(height: 8),
                            LinearProgressIndicator(
                              value: dlStatus == DownloadStatus.verifying
                                  ? null
                                  : activeDownload.progress,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            if (dlStatus == DownloadStatus.downloading) ...[
                              const SizedBox(height: 6),
                              Text(
                                '${Formatters.bytes(activeDownload.downloadedBytes)} / ${Formatters.bytes(activeDownload.expectedSizeBytes)}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ],
                        ],
                      ),
                    ),
                  ),
                ),

              // Multi-repository selector (duplicate package comparison!)
              if (bundle.hasMultipleRepos) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 6),
                  child: Text(
                    'Available in ${bundle.sources.length} repositories',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: bundle.sources.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final src = bundle.sources[i];
                      return ChoiceChip(
                        label: Text(
                          '${src.repoName} (v${src.latestVersionName})',
                        ),
                        selected: src.repoId == activeApp.repoId,
                        onSelected: (_) =>
                            setState(() => _selectedRepoId = src.repoId),
                      );
                    },
                  ),
                ),
              ],

              // Summary & Spec metrics strip
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _SpecTile(
                      label: 'Version',
                      value: 'v${activeApp.latestVersionName}',
                    ),
                    _SpecTile(
                      label: 'Size',
                      value: Formatters.bytes(activeApp.latestSizeBytes),
                    ),
                    _SpecTile(
                      label: 'Min OS',
                      value: Formatters.androidSdkName(activeApp.minSdkVersion),
                    ),
                    _SpecTile(
                      label: 'Repo',
                      value: activeApp.repoName,
                    ),
                  ],
                ),
              ),

              if (installed != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: hasUpdate
                          ? scheme.primaryContainer.withValues(alpha: 0.45)
                          : scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          hasUpdate
                              ? Icons.system_update_rounded
                              : Icons.check_circle_outline_rounded,
                          size: 18,
                          color: hasUpdate ? scheme.primary : scheme.secondary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          hasUpdate
                              ? 'Installed: v${installed.versionName} → Update to v${activeApp.latestVersionName}'
                              : 'Installed: v${installed.versionName} (Up to date)',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Screenshots gallery
              if (activeApp.screenshots.isNotEmpty) ...[
                const SizedBox(height: 6),
                SizedBox(
                  height: 290,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: activeApp.screenshots.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: CachedNetworkImage(
                          imageUrl: activeApp.screenshots[i],
                          height: 290,
                          fit: BoxFit.cover,
                          memCacheHeight: 680,
                          placeholder: (_, __) => Container(
                            width: 160,
                            color: scheme.surfaceContainerHigh,
                          ),
                          errorWidget: (_, __, ___) => const SizedBox.shrink(),
                        ),
                      );
                    },
                  ),
                ),
              ],

              // Summary & Description
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
                child: Text(
                  'About this app',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  activeApp.summary,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  activeApp.description.isNotEmpty
                      ? activeApp.description.replaceAll(RegExp(r'<[^>]*>'), '')
                      : activeApp.summary,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ),

              // Changelog
              if (activeApp.changelog != null &&
                  activeApp.changelog!.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                  child: GlassCard(
                    useBackdropBlur: true,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "What's new in v${activeApp.latestVersionName}",
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            activeApp.changelog!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],

              // Anti-features
              if (activeApp.antiFeatures.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
                  child: Text(
                    'Anti-features',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: activeApp.antiFeatures
                        .map(
                          (af) => Chip(
                            avatar: Icon(
                              Icons.warning_amber_rounded,
                              size: 16,
                              color: scheme.error,
                            ),
                            label: Text(af),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],

              // Details / Metadata card
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
                child: GlassCard(
                  child: Column(
                    children: [
                      _MetaRow(
                        icon: Icons.gavel_rounded,
                        label: 'License',
                        value: activeApp.license,
                      ),
                      const Divider(indent: 52),
                      _MetaRow(
                        icon: Icons.update_rounded,
                        label: 'Last updated',
                        value: Formatters.dateFromMillis(
                          activeApp.lastUpdatedAt,
                        ),
                      ),
                      if (activeApp.categories.isNotEmpty) ...[
                        const Divider(indent: 52),
                        _MetaRow(
                          icon: Icons.category_outlined,
                          label: 'Categories',
                          value: activeApp.categories.join(', '),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Links
              if (activeApp.sourceCode != null ||
                  activeApp.website != null ||
                  activeApp.issueTracker != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Card(
                    child: Column(
                      children: [
                        if (activeApp.sourceCode != null)
                          ListTile(
                            leading: const Icon(Icons.code_rounded),
                            title: const Text('Source code'),
                            subtitle: Text(
                              activeApp.sourceCode!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                            onTap: () => _openUrl(activeApp.sourceCode!),
                          ),
                        if (activeApp.website != null)
                          ListTile(
                            leading: const Icon(Icons.language_rounded),
                            title: const Text('Website'),
                            subtitle: Text(
                              activeApp.website!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                            onTap: () => _openUrl(activeApp.website!),
                          ),
                        if (activeApp.issueTracker != null)
                          ListTile(
                            leading: const Icon(Icons.bug_report_outlined),
                            title: const Text('Issue tracker'),
                            subtitle: Text(
                              activeApp.issueTracker!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                            onTap: () => _openUrl(activeApp.issueTracker!),
                          ),
                      ],
                    ),
                  ),
                ),

              // Expandable permissions
              if (activeApp.permissions.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.shield_outlined),
                          title: Text(
                            'Permissions (${activeApp.permissions.length})',
                          ),
                          trailing: Icon(
                            _showPermissions
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                          ),
                          onTap: () => setState(
                            () => _showPermissions = !_showPermissions,
                          ),
                        ),
                        if (_showPermissions)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: activeApp.permissions
                                  .map(
                                    (perm) => Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 3,
                                      ),
                                      child: Text(
                                        perm.replaceFirst(
                                          'android.permission.',
                                          '',
                                        ),
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          fontFamily: 'monospace',
                                          color: scheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

              // Version selector
              if (repoVersions.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.layers_outlined),
                          title: Text(
                            'Versions (${repoVersions.length})',
                          ),
                          trailing: Icon(
                            _showAllVersions
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                          ),
                          onTap: () => setState(
                            () => _showAllVersions = !_showAllVersions,
                          ),
                        ),
                        if (_showAllVersions)
                          ...repoVersions.take(15).map(
                                (v) => ListTile(
                                  title: Text('v${v.versionName} (${v.versionCode})'),
                                  subtitle: Text(
                                    '${Formatters.bytes(v.sizeBytes)} • ${Formatters.androidSdkName(v.minSdkVersion)}+',
                                  ),
                                  trailing: FilledButton.tonal(
                                    onPressed: () {
                                      ref
                                          .read(downloadManagerProvider)
                                          .enqueueInstall(
                                            app: activeApp,
                                            version: v,
                                          );
                                      _showSnack(
                                        context,
                                        'Downloading v${v.versionName}…',
                                      );
                                    },
                                    child: const Text('Install'),
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showSnack(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      dense: true,
      leading: Icon(icon, size: 20, color: scheme.onSurfaceVariant),
      title: Text(label, style: const TextStyle(fontSize: 13)),
      trailing: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 190),
        child: Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.end,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: scheme.onSurface,
          ),
        ),
      ),
    );
  }
}
