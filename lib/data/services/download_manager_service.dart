import 'dart:async';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;

import '../../core/database/app_database.dart';
import '../../core/utils/app_logger.dart';
import '../models/store_models.dart';
import 'android_platform_service.dart';
import 'file_ops.dart';
import 'signature_verifier.dart';

/// Real APK download & installation manager backed by Dio streaming downloads,
/// SHA-256 integrity validation, APK archive inspection, and Android's
/// `PackageInstaller` session API. Web/Chrome safe via [PlatformFileOps].
class DownloadManagerService {
  DownloadManagerService({
    required AppDatabase database,
    required Dio dio,
    required SignatureVerifier signatureVerifier,
    required AndroidPlatformService platformService,
    this.onPackageInstalled,
  })  : _db = database,
        _dio = dio,
        _verifier = signatureVerifier,
        _platform = platformService {
    _installerSub = _platform.installerEvents.listen(_handleInstallerEvent);
  }

  final AppDatabase _db;
  final Dio _dio;
  final SignatureVerifier _verifier;
  final AndroidPlatformService _platform;
  final void Function(String packageName)? onPackageInstalled;

  final Map<String, CancelToken> _cancelTokens = {};
  final Map<String, String> _activePkgToDownloadId = {};
  StreamSubscription<InstallerEvent>? _installerSub;

  Future<String> enqueueInstall({
    required StoreApp app,
    required StoreAppVersion version,
    bool autoInstall = true,
  }) async {
    final id = '${version.packageName}@${version.versionCode}';
    final now = DateTime.now().millisecondsSinceEpoch;

    await cancelDownload(id);

    await _db.upsertDownload(
      DownloadsCompanion(
        id: Value(id),
        repoId: Value(version.repoId),
        packageName: Value(version.packageName),
        appName: Value(app.name),
        versionName: Value(version.versionName),
        versionCode: Value(version.versionCode),
        apkUrl: Value(version.apkUrl),
        expectedSha256: Value(version.hash),
        expectedSizeBytes: Value(version.sizeBytes),
        status: Value(DownloadStatus.queued.name),
        progress: const Value(0.0),
        downloadedBytes: const Value(0),
        speedBytesPerSec: const Value(0.0),
        errorMessage: const Value(null),
        iconUrl: Value(app.iconUrl),
        createdAt: Value(now),
        updatedAt: Value(now),
      ),
    );

    unawaited(_executeDownload(id, version, autoInstall: autoInstall));
    return id;
  }

  Future<void> _executeDownload(
    String id,
    StoreAppVersion version, {
    required bool autoInstall,
  }) async {
    if (!PlatformFileOps.supportsLocalFiles) {
      await _updateDownload(
        id,
        status: DownloadStatus.failed,
        errorMessage:
            'Direct APK downloads & installs are supported on Android (not Chrome web preview).',
      );
      return;
    }

    final cancelToken = CancelToken();
    _cancelTokens[id] = cancelToken;

    String? apkPath;
    try {
      final dirPath = await PlatformFileOps.getCacheSubdir('nova_apks');
      final safeName = '${version.packageName}_${version.versionCode}.apk';
      apkPath = p.join(dirPath, safeName);

      await PlatformFileOps.deleteIfExists(apkPath);

      await _updateDownload(
        id,
        status: DownloadStatus.downloading,
        progress: 0,
        downloadedBytes: 0,
        speed: 0,
      );

      var lastEmitMs = DateTime.now().millisecondsSinceEpoch;
      var lastBytes = 0;

      await _dio.download(
        version.apkUrl,
        apkPath,
        cancelToken: cancelToken,
        deleteOnError: true,
        options: Options(
          responseType: ResponseType.stream,
          receiveTimeout: const Duration(minutes: 10),
        ),
        onReceiveProgress: (received, total) {
          final nowMs = DateTime.now().millisecondsSinceEpoch;
          final dtMs = nowMs - lastEmitMs;
          if (dtMs >= 200 || (total > 0 && received >= total)) {
            final dBytes = received - lastBytes;
            final speed = dtMs > 0 ? (dBytes * 1000.0) / dtMs : 0.0;
            lastEmitMs = nowMs;
            lastBytes = received;

            final expected = total > 0 ? total : version.sizeBytes;
            final progress =
                expected > 0 ? (received / expected).clamp(0.0, 1.0) : 0.0;

            unawaited(
              _updateDownload(
                id,
                status: DownloadStatus.downloading,
                progress: progress,
                downloadedBytes: received,
                speed: speed,
              ),
            );
          }
        },
      );

      // Step 1: SHA-256 verification
      await _updateDownload(
        id,
        status: DownloadStatus.verifying,
        progress: 1.0,
        speed: 0,
        localFilePath: apkPath,
      );

      if (version.hash.isNotEmpty) {
        final hashOk = await _verifier.verifyFileSha256(
          filePath: apkPath,
          expectedSha256: version.hash,
        );
        if (!hashOk) {
          await PlatformFileOps.deleteIfExists(apkPath);
          await _updateDownload(
            id,
            status: DownloadStatus.failed,
            errorMessage: 'SHA-256 integrity check failed. APK deleted.',
          );
          return;
        }
      }

      // Step 2: APK metadata validation on Android
      if (_platform.isAndroid) {
        final archiveInfo = await _platform.getApkArchiveInfo(apkPath);
        if (archiveInfo == null) {
          await _updateDownload(
            id,
            status: DownloadStatus.failed,
            errorMessage: 'Downloaded file is not a valid Android APK.',
          );
          return;
        }
        if (archiveInfo.packageName != version.packageName) {
          await PlatformFileOps.deleteIfExists(apkPath);
          await _updateDownload(
            id,
            status: DownloadStatus.failed,
            errorMessage:
                'Package mismatch: expected ${version.packageName}, got ${archiveInfo.packageName}.',
          );
          return;
        }
      }

      if (!autoInstall) {
        await _updateDownload(
          id,
          status: DownloadStatus.installed,
          localFilePath: apkPath,
        );
        return;
      }

      if (!_platform.isAndroid) {
        await _updateDownload(
          id,
          status: DownloadStatus.failed,
          localFilePath: apkPath,
          errorMessage:
              'APK verified and saved. Installing APKs requires an Android device.',
        );
        return;
      }

      final canInstall = await _platform.canRequestPackageInstalls();
      if (!canInstall) {
        await _platform.openInstallPermissionSettings();
        await _updateDownload(
          id,
          status: DownloadStatus.failed,
          localFilePath: apkPath,
          errorMessage:
              'Allow "Install unknown apps" for Nova Store, then tap Retry.',
        );
        return;
      }

      _activePkgToDownloadId[version.packageName] = id;
      await _updateDownload(
        id,
        status: DownloadStatus.installing,
        localFilePath: apkPath,
      );

      final started = await _platform.installApk(
        apkPath: apkPath,
        packageName: version.packageName,
      );
      if (!started) {
        await _updateDownload(
          id,
          status: DownloadStatus.failed,
          localFilePath: apkPath,
          errorMessage: 'Could not start Android PackageInstaller session.',
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        await _updateDownload(id, status: DownloadStatus.cancelled, speed: 0);
      } else {
        await _updateDownload(
          id,
          status: DownloadStatus.failed,
          speed: 0,
          errorMessage: e.message ?? 'Download failed.',
        );
      }
    } catch (e, st) {
      AppLogger.error('Download', 'Error downloading $id', e, st);
      await _updateDownload(
        id,
        status: DownloadStatus.failed,
        speed: 0,
        errorMessage: e.toString(),
      );
    } finally {
      _cancelTokens.remove(id);
    }
  }

  Future<void> retryDownload(Download existing) async {
    final localPath = existing.localFilePath;
    if (localPath != null && await PlatformFileOps.exists(localPath)) {
      if (existing.expectedSha256.isNotEmpty) {
        final ok = await _verifier.verifyFileSha256(
          filePath: localPath,
          expectedSha256: existing.expectedSha256,
        );
        if (ok && _platform.isAndroid) {
          final canInstall = await _platform.canRequestPackageInstalls();
          if (!canInstall) {
            await _platform.openInstallPermissionSettings();
            await _updateDownload(
              existing.id,
              status: DownloadStatus.failed,
              errorMessage:
                  'Allow "Install unknown apps" for Nova Store, then tap Retry.',
            );
            return;
          }
          _activePkgToDownloadId[existing.packageName] = existing.id;
          await _updateDownload(
            existing.id,
            status: DownloadStatus.installing,
            errorMessage: null,
          );
          await _platform.installApk(
            apkPath: localPath,
            packageName: existing.packageName,
          );
          return;
        }
      }
    }

    final repo = await _db.getRepositoryById(existing.repoId);
    final syntheticVersion = StoreAppVersion(
      repoId: existing.repoId,
      repoUrl: repo?.url ?? '',
      repoName: repo?.name ?? 'Repository',
      packageName: existing.packageName,
      versionCode: existing.versionCode,
      versionName: existing.versionName,
      apkName: existing.apkUrl.split('/').last,
      hash: existing.expectedSha256,
      hashType: 'sha256',
      sizeBytes: existing.expectedSizeBytes,
      minSdkVersion: 0,
      targetSdkVersion: 0,
      permissions: const [],
      nativeCodes: const [],
      addedAt: 0,
    );

    unawaited(
      _executeDownload(existing.id, syntheticVersion, autoInstall: true),
    );
  }

  Future<void> cancelDownload(String id) async {
    final token = _cancelTokens.remove(id);
    if (token != null && !token.isCancelled) {
      token.cancel('Cancelled by user');
    }
  }

  Future<void> removeDownload(Download item) async {
    await cancelDownload(item.id);
    if (item.localFilePath != null) {
      await PlatformFileOps.deleteIfExists(item.localFilePath!);
    }
    await _db.deleteDownload(item.id);
  }

  Future<void> clearFinished() => _db.clearCompletedDownloads();

  void _handleInstallerEvent(InstallerEvent event) {
    final downloadId = _activePkgToDownloadId[event.packageName];
    if (downloadId == null) return;

    AppLogger.info(
      'Installer',
      'Event for ${event.packageName}: ${event.status} (${event.message})',
    );

    switch (event.status) {
      case 'pending_user_action':
        unawaited(
          _updateDownload(
            downloadId,
            status: DownloadStatus.pendingUserAction,
          ),
        );
        break;
      case 'success':
        _activePkgToDownloadId.remove(event.packageName);
        unawaited(
          _updateDownload(
            downloadId,
            status: DownloadStatus.installed,
            progress: 1.0,
            errorMessage: null,
          ),
        );
        onPackageInstalled?.call(event.packageName);
        break;
      case 'aborted':
        _activePkgToDownloadId.remove(event.packageName);
        unawaited(
          _updateDownload(
            downloadId,
            status: DownloadStatus.cancelled,
            errorMessage: event.message ?? 'Installation cancelled.',
          ),
        );
        break;
      case 'failure':
      default:
        _activePkgToDownloadId.remove(event.packageName);
        unawaited(
          _updateDownload(
            downloadId,
            status: DownloadStatus.failed,
            errorMessage: event.message ?? 'Installation failed.',
          ),
        );
        break;
    }
  }

  Future<void> _updateDownload(
    String id, {
    required DownloadStatus status,
    double? progress,
    int? downloadedBytes,
    double? speed,
    String? localFilePath,
    String? errorMessage,
  }) {
    return (_db.update(_db.downloads)..where((d) => d.id.equals(id))).write(
      DownloadsCompanion(
        status: Value(status.name),
        progress: progress != null ? Value(progress) : const Value.absent(),
        downloadedBytes: downloadedBytes != null
            ? Value(downloadedBytes)
            : const Value.absent(),
        speedBytesPerSec:
            speed != null ? Value(speed) : const Value.absent(),
        localFilePath: localFilePath != null
            ? Value(localFilePath)
            : const Value.absent(),
        errorMessage: Value(errorMessage),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  void dispose() {
    _installerSub?.cancel();
    for (final token in _cancelTokens.values) {
      if (!token.isCancelled) token.cancel();
    }
    _cancelTokens.clear();
  }
}
