import 'dart:convert';
import 'dart:typed_data';

import '../../core/database/app_database.dart' as db;

enum DownloadStatus {
  queued,
  downloading,
  verifying,
  installing,
  pendingUserAction,
  installed,
  failed,
  cancelled;

  static DownloadStatus fromString(String value) {
    return DownloadStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => DownloadStatus.failed,
    );
  }

  bool get isActive =>
      this == DownloadStatus.queued ||
      this == DownloadStatus.downloading ||
      this == DownloadStatus.verifying ||
      this == DownloadStatus.installing ||
      this == DownloadStatus.pendingUserAction;
}

enum SortOption {
  updated('Recently updated', 'updated'),
  added('Recently added', 'added'),
  name('Name (A–Z)', 'name'),
  size('Smallest size', 'size');

  const SortOption(this.label, this.dbKey);
  final String label;
  final String dbKey;
}

/// Clean immutable representation of an application from a repository.
class StoreApp {
  const StoreApp({
    required this.repoId,
    required this.repoName,
    required this.packageName,
    required this.name,
    required this.summary,
    required this.description,
    required this.developer,
    required this.categories,
    required this.license,
    required this.addedAt,
    required this.lastUpdatedAt,
    required this.latestVersionName,
    required this.latestVersionCode,
    required this.latestSizeBytes,
    required this.minSdkVersion,
    required this.permissions,
    required this.screenshots,
    required this.antiFeatures,
    required this.suggestedVersionCode,
    required this.isFeatured,
    this.website,
    this.sourceCode,
    this.issueTracker,
    this.changelog,
    this.donateUrl,
    this.iconUrl,
  });

  final String repoId;
  final String repoName;
  final String packageName;
  final String name;
  final String summary;
  final String description;
  final String developer;
  final List<String> categories;
  final String license;
  final String? website;
  final String? sourceCode;
  final String? issueTracker;
  final String? changelog;
  final String? donateUrl;
  final String? iconUrl;
  final List<String> screenshots;
  final List<String> antiFeatures;
  final int addedAt;
  final int lastUpdatedAt;
  final String latestVersionName;
  final int latestVersionCode;
  final int latestSizeBytes;
  final int minSdkVersion;
  final List<String> permissions;
  final int suggestedVersionCode;
  final bool isFeatured;

  factory StoreApp.fromDb(db.App row) {
    return StoreApp(
      repoId: row.repoId,
      repoName: row.repoName,
      packageName: row.packageName,
      name: row.name,
      summary: row.summary,
      description: row.description,
      developer: row.developer,
      categories: _decodeStringList(row.categoriesJson),
      license: row.license,
      website: row.website,
      sourceCode: row.sourceCode,
      issueTracker: row.issueTracker,
      changelog: row.changelog,
      donateUrl: row.donateUrl,
      iconUrl: row.iconUrl,
      screenshots: _decodeStringList(row.screenshotsJson),
      antiFeatures: _decodeStringList(row.antiFeaturesJson),
      addedAt: row.addedAt,
      lastUpdatedAt: row.lastUpdatedAt,
      latestVersionName: row.latestVersionName,
      latestVersionCode: row.latestVersionCode,
      latestSizeBytes: row.latestSizeBytes,
      minSdkVersion: row.minSdkVersion,
      permissions: _decodeStringList(row.permissionsJson),
      suggestedVersionCode: row.suggestedVersionCode,
      isFeatured: row.isFeatured,
    );
  }
}

/// Specific APK release version of a [StoreApp] in a repository.
class StoreAppVersion {
  const StoreAppVersion({
    required this.repoId,
    required this.repoUrl,
    required this.repoName,
    required this.packageName,
    required this.versionCode,
    required this.versionName,
    required this.apkName,
    required this.hash,
    required this.hashType,
    required this.sizeBytes,
    required this.minSdkVersion,
    required this.targetSdkVersion,
    required this.permissions,
    required this.nativeCodes,
    required this.addedAt,
    this.signer,
  });

  final String repoId;
  final String repoUrl;
  final String repoName;
  final String packageName;
  final int versionCode;
  final String versionName;
  final String apkName;
  final String hash;
  final String hashType;
  final int sizeBytes;
  final int minSdkVersion;
  final int targetSdkVersion;
  final List<String> permissions;
  final List<String> nativeCodes;
  final int addedAt;
  final String? signer;

  String get apkUrl {
    final base = repoUrl.endsWith('/')
        ? repoUrl.substring(0, repoUrl.length - 1)
        : repoUrl;
    final cleanApk = apkName.startsWith('/') ? apkName.substring(1) : apkName;
    return '$base/$cleanApk';
  }

  factory StoreAppVersion.fromDb(
    db.AppVersion row, {
    required String repoUrl,
    required String repoName,
  }) {
    return StoreAppVersion(
      repoId: row.repoId,
      repoUrl: repoUrl,
      repoName: repoName,
      packageName: row.packageName,
      versionCode: row.versionCode,
      versionName: row.versionName,
      apkName: row.apkName,
      hash: row.hash,
      hashType: row.hashType,
      sizeBytes: row.sizeBytes,
      minSdkVersion: row.minSdkVersion,
      targetSdkVersion: row.targetSdkVersion,
      permissions: _decodeStringList(row.permissionsJson),
      nativeCodes: _decodeStringList(row.nativeCodesJson),
      addedAt: row.addedAt,
      signer: row.signer,
    );
  }
}

/// Installed application reported by Android's PackageManager.
class InstalledAppInfo {
  const InstalledAppInfo({
    required this.packageName,
    required this.appName,
    required this.versionName,
    required this.versionCode,
    required this.isSystemApp,
    this.firstInstallTime = 0,
    this.lastUpdateTime = 0,
    this.installerPackageName,
    this.iconBytes,
  });

  final String packageName;
  final String appName;
  final String versionName;
  final int versionCode;
  final bool isSystemApp;
  final int firstInstallTime;
  final int lastUpdateTime;
  final String? installerPackageName;
  final Uint8List? iconBytes;

  factory InstalledAppInfo.fromMap(Map<Object?, Object?> map) {
    final rawIcon = map['iconBytes'];
    Uint8List? icon;
    if (rawIcon is Uint8List) {
      icon = rawIcon;
    } else if (rawIcon is List<int>) {
      icon = Uint8List.fromList(rawIcon);
    }
    return InstalledAppInfo(
      packageName: (map['packageName'] ?? '') as String,
      appName: (map['appName'] ?? '') as String,
      versionName: (map['versionName'] ?? '') as String,
      versionCode: (map['versionCode'] as num?)?.toInt() ?? 0,
      isSystemApp: (map['isSystemApp'] as bool?) ?? false,
      firstInstallTime: (map['firstInstallTime'] as num?)?.toInt() ?? 0,
      lastUpdateTime: (map['lastUpdateTime'] as num?)?.toInt() ?? 0,
      installerPackageName: map['installerPackageName'] as String?,
      iconBytes: icon,
    );
  }
}

/// Represents an available update matching an installed app with a newer
/// version in one or more enabled repositories.
class UpdateCandidate {
  const UpdateCandidate({
    required this.installed,
    required this.availableApp,
    required this.targetVersion,
    required this.allSources,
    this.isIgnored = false,
  });

  final InstalledAppInfo installed;
  final StoreApp availableApp;
  final StoreAppVersion? targetVersion;
  final List<StoreApp> allSources;
  final bool isIgnored;
}

/// Result returned after synchronizing a single repository.
class SyncResult {
  const SyncResult({
    required this.repoId,
    required this.repoName,
    required this.success,
    this.appCount = 0,
    this.notModified = false,
    this.signatureVerified = false,
    this.verifiedFingerprint,
    this.errorMessage,
    this.duration = Duration.zero,
  });

  final String repoId;
  final String repoName;
  final bool success;
  final int appCount;
  final bool notModified;
  final bool signatureVerified;
  final String? verifiedFingerprint;
  final String? errorMessage;
  final Duration duration;
}

/// Verification result for a signed F-Droid index JAR or APK file.
class SignatureVerificationResult {
  const SignatureVerificationResult({
    required this.verified,
    required this.method,
    this.fingerprintSha256,
    this.subject,
    this.issuer,
    this.error,
  });

  final bool verified;
  final String method;
  final String? fingerprintSha256;
  final String? subject;
  final String? issuer;
  final String? error;
}

/// Metadata extracted from a downloaded APK archive via Android PackageManager.
class ApkArchiveInfo {
  const ApkArchiveInfo({
    required this.packageName,
    required this.versionName,
    required this.versionCode,
    this.appName,
    this.minSdkVersion,
  });

  final String packageName;
  final String versionName;
  final int versionCode;
  final String? appName;
  final int? minSdkVersion;
}

/// Filter options for Explore screen.
class ExploreFilterState {
  const ExploreFilterState({
    this.category = 'All',
    this.repoId,
    this.sortBy = SortOption.updated,
    this.onlyWithSource = false,
    this.hideAntiFeatures = false,
  });

  final String category;
  final String? repoId;
  final SortOption sortBy;
  final bool onlyWithSource;
  final bool hideAntiFeatures;

  ExploreFilterState copyWith({
    String? category,
    String? repoId,
    bool clearRepo = false,
    SortOption? sortBy,
    bool? onlyWithSource,
    bool? hideAntiFeatures,
  }) {
    return ExploreFilterState(
      category: category ?? this.category,
      repoId: clearRepo ? null : (repoId ?? this.repoId),
      sortBy: sortBy ?? this.sortBy,
      onlyWithSource: onlyWithSource ?? this.onlyWithSource,
      hideAntiFeatures: hideAntiFeatures ?? this.hideAntiFeatures,
    );
  }

  int get activeFilterCount {
    var count = 0;
    if (category != 'All') count++;
    if (repoId != null) count++;
    if (onlyWithSource) count++;
    if (hideAntiFeatures) count++;
    return count;
  }
}

/// Full app detail payload aggregating duplicate entries across repositories.
class AppDetailsBundle {
  const AppDetailsBundle({
    required this.primaryApp,
    required this.sources,
    required this.versions,
    this.installedInfo,
    this.isFavorite = false,
  });

  final StoreApp primaryApp;
  final List<StoreApp> sources;
  final List<StoreAppVersion> versions;
  final InstalledAppInfo? installedInfo;
  final bool isFavorite;

  bool get hasUpdate =>
      installedInfo != null &&
      primaryApp.latestVersionCode > installedInfo!.versionCode;

  bool get hasMultipleRepos => sources.length > 1;
}

List<String> _decodeStringList(String raw) {
  if (raw.isEmpty) return const [];
  try {
    final decoded = jsonDecode(raw);
    if (decoded is List) {
      return decoded.whereType<String>().toList();
    }
  } catch (_) {}
  return const [];
}
