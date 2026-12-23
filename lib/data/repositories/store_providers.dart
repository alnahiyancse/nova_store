import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/database/app_database.dart';
import '../../core/network/dio_client.dart';
import '../models/store_models.dart';
import '../services/android_platform_service.dart';
import '../services/download_manager_service.dart';
import '../services/repo_sync_service.dart';
import '../services/signature_verifier.dart';

/// Singleton Drift database provider.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Singleton Dio HTTP client.
final dioProvider = Provider<Dio>((ref) {
  final dio = createDioClient();
  ref.onDispose(dio.close);
  return dio;
});

/// Native Android platform bridge provider.
final androidPlatformProvider = Provider<AndroidPlatformService>((ref) {
  return AndroidPlatformService();
});

/// Signature & SHA-256 verification service.
final signatureVerifierProvider = Provider<SignatureVerifier>((ref) {
  return SignatureVerifier(ref.watch(androidPlatformProvider));
});

/// Repository synchronization service.
final repoSyncServiceProvider = Provider<RepoSyncService>((ref) {
  return RepoSyncService(
    database: ref.watch(appDatabaseProvider),
    dio: ref.watch(dioProvider),
    signatureVerifier: ref.watch(signatureVerifierProvider),
  );
});

/// Real APK download & PackageInstaller manager.
final downloadManagerProvider = Provider<DownloadManagerService>((ref) {
  final manager = DownloadManagerService(
    database: ref.watch(appDatabaseProvider),
    dio: ref.watch(dioProvider),
    signatureVerifier: ref.watch(signatureVerifierProvider),
    platformService: ref.watch(androidPlatformProvider),
    onPackageInstalled: (_) {
      ref.invalidate(installedAppsProvider);
    },
  );
  ref.onDispose(manager.dispose);
  return manager;
});

/// Reactive list of configured repositories.
final repositoriesProvider = StreamProvider<List<Repository>>((ref) {
  return ref.watch(appDatabaseProvider).watchRepositories();
});

/// Reactive download queue / history.
final downloadsStreamProvider = StreamProvider<List<Download>>((ref) {
  return ref.watch(appDatabaseProvider).watchDownloads();
});

/// Active downloads mapped by packageName for instant UI status badges.
final activeDownloadByPackageProvider = Provider<Map<String, Download>>((ref) {
  final downloads = ref.watch(downloadsStreamProvider).value ?? const [];
  final map = <String, Download>{};
  for (final d in downloads) {
    final status = DownloadStatus.fromString(d.status);
    if (status.isActive || !map.containsKey(d.packageName)) {
      map[d.packageName] = d;
    }
  }
  return map;
});

/// Reactive favorited package names.
final favoritePackagesProvider = StreamProvider<Set<String>>((ref) {
  return ref.watch(appDatabaseProvider).watchFavoritePackageNames();
});

/// Reactive map of ignored updates: packageName -> ignoredVersionCode.
final ignoredUpdatesProvider = StreamProvider<Map<String, int>>((ref) {
  return ref.watch(appDatabaseProvider).watchIgnoredUpdates();
});

/// All installed applications on the Android device.
final installedAppsProvider = FutureProvider<List<InstalledAppInfo>>((ref) async {
  return ref.watch(androidPlatformProvider).getInstalledApps(
        includeSystem: false,
        includeIcons: true,
      );
});

/// Installed apps indexed by packageName for O(1) lookups.
final installedAppsMapProvider = Provider<Map<String, InstalledAppInfo>>((ref) {
  final list = ref.watch(installedAppsProvider).value ?? const [];
  return {for (final app in list) app.packageName: app};
});

/// Available updates computed by comparing Android PackageManager installed
/// apps against all enabled repositories in Drift.
final availableUpdatesProvider =
    FutureProvider<List<UpdateCandidate>>((ref) async {
  final installed = await ref.watch(installedAppsProvider.future);
  if (installed.isEmpty) return const [];

  final db = ref.watch(appDatabaseProvider);
  final repos = await db.getAllRepositories();
  final repoMap = {for (final r in repos) r.id: r};
  final ignored = ref.watch(ignoredUpdatesProvider).value ?? const {};

  final pkgSet = installed.map((e) => e.packageName).toSet();
  final catalogRows = await db.getAppsByPackages(pkgSet);

  // Group matching catalog entries by packageName.
  final grouped = <String, List<StoreApp>>{};
  for (final row in catalogRows) {
    grouped.putIfAbsent(row.packageName, () => []).add(StoreApp.fromDb(row));
  }

  final candidates = <UpdateCandidate>[];
  for (final inst in installed) {
    final sources = grouped[inst.packageName];
    if (sources == null || sources.isEmpty) continue;

    // Pick highest versionCode across all enabled repositories.
    sources.sort((a, b) => b.latestVersionCode.compareTo(a.latestVersionCode));
    final best = sources.first;
    if (best.latestVersionCode <= inst.versionCode) continue;

    final versions = await db.getVersionsForPackage(inst.packageName);
    StoreAppVersion? target;
    for (final v in versions) {
      if (v.repoId == best.repoId && v.versionCode == best.latestVersionCode) {
        final r = repoMap[v.repoId];
        target = StoreAppVersion.fromDb(
          v,
          repoUrl: r?.url ?? '',
          repoName: r?.name ?? best.repoName,
        );
        break;
      }
    }

    final ignoredVc = ignored[inst.packageName];
    candidates.add(
      UpdateCandidate(
        installed: inst,
        availableApp: best,
        targetVersion: target,
        allSources: sources,
        isIgnored: ignoredVc != null && ignoredVc >= best.latestVersionCode,
      ),
    );
  }

  return candidates;
});

/// Total cached unique app count.
final totalAppCountProvider = FutureProvider<int>((ref) async {
  // Rebuild when repositories change (e.g. after sync).
  ref.watch(repositoriesProvider);
  return ref.watch(appDatabaseProvider).getTotalAppCount();
});

/// Global sync state notifier for manual & initial repository refreshes.
class SyncControllerState {
  const SyncControllerState({
    this.isSyncing = false,
    this.currentRepo,
    this.statusMessage,
    this.lastResults = const [],
  });

  final bool isSyncing;
  final String? currentRepo;
  final String? statusMessage;
  final List<SyncResult> lastResults;
}

class SyncController extends Notifier<SyncControllerState> {
  @override
  SyncControllerState build() => const SyncControllerState();

  Future<List<SyncResult>> syncAll({bool force = false}) async {
    if (state.isSyncing) return state.lastResults;
    state = const SyncControllerState(
      isSyncing: true,
      statusMessage: 'Preparing sync…',
    );

    final service = ref.read(repoSyncServiceProvider);
    final results = await service.syncAllEnabled(
      force: force,
      onProgress: (repoName, status) {
        state = SyncControllerState(
          isSyncing: true,
          currentRepo: repoName,
          statusMessage: status,
          lastResults: state.lastResults,
        );
      },
    );

    state = SyncControllerState(
      isSyncing: false,
      statusMessage: null,
      lastResults: results,
    );

    ref.invalidate(totalAppCountProvider);
    ref.invalidate(availableUpdatesProvider);
    return results;
  }

  Future<SyncResult> syncOne(Repository repo, {bool force = true}) async {
    state = SyncControllerState(
      isSyncing: true,
      currentRepo: repo.name,
      statusMessage: 'Downloading index…',
    );
    final service = ref.read(repoSyncServiceProvider);
    final result = await service.syncRepository(
      repo,
      force: force,
      onStatus: (status) {
        state = SyncControllerState(
          isSyncing: true,
          currentRepo: repo.name,
          statusMessage: status,
        );
      },
    );
    state = SyncControllerState(
      isSyncing: false,
      lastResults: [result],
    );
    ref.invalidate(totalAppCountProvider);
    ref.invalidate(availableUpdatesProvider);
    return result;
  }
}

final syncControllerProvider =
    NotifierProvider<SyncController, SyncControllerState>(SyncController.new);
