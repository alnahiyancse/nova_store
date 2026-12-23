import 'package:material_ui/material_ui.dart';

import '../../core/database/app_database.dart' show Download;
import '../../data/models/store_models.dart';

/// Smart button that reflects installation, update, download progress,
/// verification, and failure states.
class SmartInstallButton extends StatelessWidget {
  const SmartInstallButton({
    super.key,
    required this.isInstalled,
    required this.hasUpdate,
    required this.activeDownload,
    required this.onInstall,
    required this.onOpen,
    required this.onCancel,
    required this.onRetry,
    this.compact = false,
  });

  final bool isInstalled;
  final bool hasUpdate;
  final Download? activeDownload;
  final VoidCallback onInstall;
  final VoidCallback onOpen;
  final VoidCallback onCancel;
  final VoidCallback onRetry;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final status = activeDownload != null
        ? DownloadStatus.fromString(activeDownload!.status)
        : null;

    if (status == DownloadStatus.downloading ||
        status == DownloadStatus.queued) {
      final progress = activeDownload!.progress;
      return OutlinedButton.icon(
        onPressed: onCancel,
        icon: SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(
            strokeWidth: 2.2,
            value: progress > 0 ? progress : null,
          ),
        ),
        label: Text(
          progress > 0 ? '${(progress * 100).round()}%' : 'Queued',
          style: const TextStyle(fontSize: 12.5),
        ),
      );
    }

    if (status == DownloadStatus.verifying) {
      return OutlinedButton.icon(
        onPressed: null,
        icon: const SizedBox(
          width: 15,
          height: 15,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
        label: const Text('Verifying'),
      );
    }

    if (status == DownloadStatus.installing ||
        status == DownloadStatus.pendingUserAction) {
      return OutlinedButton.icon(
        onPressed: null,
        icon: Icon(Icons.install_mobile_rounded, size: 16, color: scheme.primary),
        label: Text(
          status == DownloadStatus.pendingUserAction ? 'Confirm' : 'Installing',
        ),
      );
    }

    if (status == DownloadStatus.failed && !isInstalled) {
      return FilledButton.tonalIcon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh_rounded, size: 16),
        label: const Text('Retry'),
      );
    }

    if (hasUpdate) {
      return FilledButton(
        onPressed: onInstall,
        style: compact
            ? FilledButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                minimumSize: const Size(0, 34),
              )
            : null,
        child: const Text('Update'),
      );
    }

    if (isInstalled) {
      return FilledButton.tonal(
        onPressed: onOpen,
        style: compact
            ? FilledButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                minimumSize: const Size(0, 34),
              )
            : null,
        child: const Text('Open'),
      );
    }

    return FilledButton(
      onPressed: onInstall,
      style: compact
          ? FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              minimumSize: const Size(0, 34),
            )
          : null,
      child: const Text('Install'),
    );
  }
}
