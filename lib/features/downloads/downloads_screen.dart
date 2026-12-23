import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/formatters.dart';
import '../../data/models/store_models.dart';
import '../../data/repositories/store_providers.dart';
import '../../shared/components/app_icon.dart';
import '../../shared/components/empty_state.dart';
import '../../shared/components/liquid_glass.dart';

class DownloadsScreen extends ConsumerWidget {
  const DownloadsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final downloadsAsync = ref.watch(downloadsStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Downloads'),
        actions: [
          TextButton(
            onPressed: () =>
                ref.read(downloadManagerProvider).clearFinished(),
            child: const Text('Clear finished'),
          ),
        ],
      ),
      body: downloadsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => EmptyStateView(
          icon: Icons.error_outline_rounded,
          title: 'Failed to load downloads',
          message: e.toString(),
        ),
        data: (items) {
          if (items.isEmpty) {
            return const EmptyStateView(
              icon: Icons.download_done_rounded,
              title: 'No downloads yet',
              message:
                  'APKs you download and verify with SHA-256 will appear here.',
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, i) {
              final d = items[i];
              final status = DownloadStatus.fromString(d.status);

              return GlassCard(
                useBackdropBlur: status.isActive,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => context.push(
                    '/app/${Uri.encodeComponent(d.packageName)}',
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            AppIcon(
                              name: d.appName,
                              iconUrl: d.iconUrl,
                              size: 46,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    d.appName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _statusLabel(status, d.versionName, d.speedBytesPerSec),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: status == DownloadStatus.failed
                                          ? scheme.error
                                          : scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (status == DownloadStatus.downloading ||
                                status == DownloadStatus.queued)
                              IconButton(
                                tooltip: 'Cancel',
                                icon: const Icon(Icons.close_rounded),
                                onPressed: () => ref
                                    .read(downloadManagerProvider)
                                    .cancelDownload(d.id),
                              )
                            else if (status == DownloadStatus.failed ||
                                status == DownloadStatus.cancelled)
                              IconButton(
                                tooltip: 'Retry',
                                icon: const Icon(Icons.refresh_rounded),
                                onPressed: () => ref
                                    .read(downloadManagerProvider)
                                    .retryDownload(d),
                              ),
                            IconButton(
                              tooltip: 'Remove',
                              icon: const Icon(Icons.delete_outline_rounded, size: 20),
                              onPressed: () => ref
                                  .read(downloadManagerProvider)
                                  .removeDownload(d),
                            ),
                          ],
                        ),
                        if (status == DownloadStatus.downloading ||
                            status == DownloadStatus.verifying) ...[
                          const SizedBox(height: 10),
                          LinearProgressIndicator(
                            value: status == DownloadStatus.verifying
                                ? null
                                : d.progress,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          if (status == DownloadStatus.downloading) ...[
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${Formatters.bytes(d.downloadedBytes)} / ${Formatters.bytes(d.expectedSizeBytes)}',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                Text(
                                  '${(d.progress * 100).round()}%',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                        if (d.errorMessage != null &&
                            d.errorMessage!.isNotEmpty) ...[
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              d.errorMessage!,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.error,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  String _statusLabel(DownloadStatus status, String version, double speed) {
    switch (status) {
      case DownloadStatus.queued:
        return 'v$version • Queued';
      case DownloadStatus.downloading:
        return 'v$version • ${Formatters.speed(speed)}';
      case DownloadStatus.verifying:
        return 'v$version • Verifying SHA-256…';
      case DownloadStatus.installing:
        return 'v$version • Installing…';
      case DownloadStatus.pendingUserAction:
        return 'v$version • Waiting for confirmation';
      case DownloadStatus.installed:
        return 'v$version • Installed';
      case DownloadStatus.failed:
        return 'v$version • Failed';
      case DownloadStatus.cancelled:
        return 'v$version • Cancelled';
    }
  }
}
