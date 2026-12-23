import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/app_logger.dart';
import '../models/store_models.dart';

/// Events emitted by Android's `PackageInstaller` via `EventChannel`.
class InstallerEvent {
  const InstallerEvent({
    required this.packageName,
    required this.status,
    this.sessionId,
    this.message,
  });

  final String packageName;
  final String status; // 'pending_user_action' | 'success' | 'failure' | 'aborted'
  final int? sessionId;
  final String? message;

  factory InstallerEvent.fromMap(Map<Object?, Object?> map) {
    return InstallerEvent(
      packageName: (map['packageName'] ?? '') as String,
      status: (map['status'] ?? 'failure') as String,
      sessionId: (map['sessionId'] as num?)?.toInt(),
      message: map['message'] as String?,
    );
  }
}

/// Bridge to Nova Store's native Kotlin platform channels for Android
/// PackageInstaller, PackageManager, and X.509 JarFile verification.
///
/// Safely degrades on non-Android platforms (Windows desktop preview / tests).
class AndroidPlatformService {
  AndroidPlatformService();

  static const MethodChannel _method =
      MethodChannel(AppConstants.platformChannel);
  static const EventChannel _events =
      EventChannel(AppConstants.installerEventChannel);

  Stream<InstallerEvent>? _installerStream;

  bool get isAndroid => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  Stream<InstallerEvent> get installerEvents {
    if (!isAndroid) return const Stream.empty();
    return _installerStream ??= _events
        .receiveBroadcastStream()
        .where((event) => event is Map)
        .map((event) => InstallerEvent.fromMap(event as Map<Object?, Object?>));
  }

  /// Checks whether Nova Store is permitted to install APKs from unknown sources.
  Future<bool> canRequestPackageInstalls() async {
    if (!isAndroid) return false;
    try {
      final res = await _method.invokeMethod<bool>('canRequestPackageInstalls');
      return res ?? false;
    } catch (e) {
      AppLogger.warn('Platform', 'canRequestPackageInstalls failed', e);
      return false;
    }
  }

  /// Opens the Android system screen to allow Nova Store to install packages.
  Future<void> openInstallPermissionSettings() async {
    if (!isAndroid) return;
    try {
      await _method.invokeMethod<void>('openInstallPermissionSettings');
    } catch (e) {
      AppLogger.warn('Platform', 'openInstallPermissionSettings failed', e);
    }
  }

  /// Begins a real Android `PackageInstaller` session for [apkPath].
  Future<bool> installApk({
    required String apkPath,
    required String packageName,
  }) async {
    if (!isAndroid) {
      AppLogger.warn(
        'Platform',
        'APK installation is only available on Android devices.',
      );
      return false;
    }
    try {
      final res = await _method.invokeMethod<bool>('installApk', {
        'apkPath': apkPath,
        'packageName': packageName,
      });
      return res ?? false;
    } on PlatformException catch (e) {
      AppLogger.error('Platform', 'installApk error', e);
      rethrow;
    }
  }

  /// Requests system-confirmed uninstallation of [packageName].
  Future<void> uninstallApp(String packageName) async {
    if (!isAndroid) return;
    try {
      await _method.invokeMethod<void>('uninstallApp', {
        'packageName': packageName,
      });
    } catch (e) {
      AppLogger.warn('Platform', 'uninstallApp failed', e);
    }
  }

  /// Launches an installed application via its launcher intent.
  Future<bool> launchApp(String packageName) async {
    if (!isAndroid) return false;
    try {
      final res = await _method.invokeMethod<bool>('launchApp', {
        'packageName': packageName,
      });
      return res ?? false;
    } catch (e) {
      AppLogger.warn('Platform', 'launchApp failed', e);
      return false;
    }
  }

  /// Opens Android App Info settings for [packageName].
  Future<void> openAppSettings(String packageName) async {
    if (!isAndroid) return;
    try {
      await _method.invokeMethod<void>('openAppSettings', {
        'packageName': packageName,
      });
    } catch (e) {
      AppLogger.warn('Platform', 'openAppSettings failed', e);
    }
  }

  /// Lists all installed applications via Android `PackageManager`.
  Future<List<InstalledAppInfo>> getInstalledApps({
    bool includeSystem = false,
    bool includeIcons = true,
  }) async {
    if (!isAndroid) return const [];
    try {
      final raw = await _method.invokeMethod<List<Object?>>(
        'getInstalledApps',
        {
          'includeSystem': includeSystem,
          'includeIcons': includeIcons,
        },
      );
      if (raw == null) return const [];
      return raw
          .whereType<Map<Object?, Object?>>()
          .map(InstalledAppInfo.fromMap)
          .toList();
    } catch (e) {
      AppLogger.error('Platform', 'getInstalledApps failed', e);
      return const [];
    }
  }

  /// Inspects an APK file on disk via `PackageManager.getPackageArchiveInfo`.
  Future<ApkArchiveInfo?> getApkArchiveInfo(String apkPath) async {
    if (!isAndroid) return null;
    try {
      final map = await _method.invokeMethod<Map<Object?, Object?>>(
        'getApkArchiveInfo',
        {'apkPath': apkPath},
      );
      if (map == null) return null;
      return ApkArchiveInfo(
        packageName: (map['packageName'] ?? '') as String,
        versionName: (map['versionName'] ?? '') as String,
        versionCode: (map['versionCode'] as num?)?.toInt() ?? 0,
        appName: map['appName'] as String?,
        minSdkVersion: (map['minSdkVersion'] as num?)?.toInt(),
      );
    } catch (e) {
      AppLogger.warn('Platform', 'getApkArchiveInfo failed', e);
      return null;
    }
  }

  /// Verifies a JAR file's X.509 signature and SHA-256 certificate fingerprint
  /// natively using `java.util.jar.JarFile`.
  Future<SignatureVerificationResult> verifyJarSignature({
    required String jarPath,
    String? expectedFingerprint,
  }) async {
    if (!isAndroid) {
      return const SignatureVerificationResult(
        verified: false,
        method: 'native-android',
        error: 'Native JarFile verification unavailable on this platform.',
      );
    }
    try {
      final map = await _method.invokeMethod<Map<Object?, Object?>>(
        'verifyJarSignature',
        {
          'jarPath': jarPath,
          'expectedFingerprint': expectedFingerprint,
        },
      );
      if (map == null) {
        return const SignatureVerificationResult(
          verified: false,
          method: 'native-android',
          error: 'Empty verification response from platform channel.',
        );
      }
      return SignatureVerificationResult(
        verified: (map['verified'] as bool?) ?? false,
        method: 'native-android-jarfile',
        fingerprintSha256: map['fingerprint'] as String?,
        subject: map['subject'] as String?,
        issuer: map['issuer'] as String?,
        error: map['error'] as String?,
      );
    } catch (e) {
      return SignatureVerificationResult(
        verified: false,
        method: 'native-android',
        error: e.toString(),
      );
    }
  }

  /// Returns Android SDK API level (e.g. 34 for Android 14).
  Future<int> getAndroidSdkInt() async {
    if (!isAndroid) return 35;
    try {
      final res = await _method.invokeMethod<int>('getAndroidSdkInt');
      return res ?? 35;
    } catch (_) {
      return 35;
    }
  }
}
