import 'package:flutter/foundation.dart';
import 'package:workmanager/workmanager.dart';

import '../../core/constants/app_constants.dart';
import '../../core/database/app_database.dart';
import '../../core/network/dio_client.dart';
import '../../core/utils/app_logger.dart';
import 'android_platform_service.dart';
import 'repo_sync_service.dart';
import 'signature_verifier.dart';

/// Top-level background entry point executed by Android WorkManager.
@pragma('vm:entry-point')
void novaWorkmanagerDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      if (taskName == AppConstants.backgroundSyncTaskName) {
        final db = AppDatabase();
        final dio = createDioClient();
        final platform = AndroidPlatformService();
        final verifier = SignatureVerifier(platform);
        final sync = RepoSyncService(
          database: db,
          dio: dio,
          signatureVerifier: verifier,
        );
        final results = await sync.syncAllEnabled(force: false);
        await db.close();
        final anyOk = results.any((r) => r.success);
        AppLogger.info(
          'BackgroundSync',
          'Finished ${results.length} repos (success=$anyOk)',
        );
        return anyOk;
      }
      return true;
    } catch (e, st) {
      AppLogger.error('BackgroundSync', 'Task failed', e, st);
      return false;
    }
  });
}

/// Manages scheduling and cancellation of periodic repository sync tasks.
class BackgroundSyncService {
  BackgroundSyncService._();

  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> initialize() async {
    if (!isSupported) return;
    try {
      await Workmanager().initialize(novaWorkmanagerDispatcher);
    } catch (e) {
      AppLogger.warn('BackgroundSync', 'Failed to initialize Workmanager', e);
    }
  }

  static Future<void> schedulePeriodicSync({
    required bool enabled,
    int intervalHours = 12,
    bool wifiOnly = true,
  }) async {
    if (!isSupported) return;
    try {
      if (!enabled) {
        await Workmanager()
            .cancelByUniqueName(AppConstants.backgroundSyncUniqueName);
        return;
      }
      final clampedHours = intervalHours.clamp(1, 72);
      await Workmanager().registerPeriodicTask(
        AppConstants.backgroundSyncUniqueName,
        AppConstants.backgroundSyncTaskName,
        frequency: Duration(hours: clampedHours),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.update,
        constraints: Constraints(
          networkType:
              wifiOnly ? NetworkType.unmetered : NetworkType.connected,
          requiresBatteryNotLow: true,
        ),
      );
    } catch (e) {
      AppLogger.warn('BackgroundSync', 'Failed to schedule sync', e);
    }
  }
}
