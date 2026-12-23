import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

import '../../core/database/app_database.dart';
import '../../core/utils/app_logger.dart';
import '../../core/utils/formatters.dart';
import '../models/store_models.dart';
import 'fdroid_index_parser.dart';
import 'file_ops.dart';
import 'signature_verifier.dart';

/// Synchronizes F-Droid compatible repositories using real signed `index-v1.jar`
/// archives. Uses background `compute()` on native platforms and byte-stream
/// parsing on Web/Chrome.
class RepoSyncService {
  RepoSyncService({
    required AppDatabase database,
    required Dio dio,
    required SignatureVerifier signatureVerifier,
  })  : _db = database,
        _dio = dio,
        _verifier = signatureVerifier;

  final AppDatabase _db;
  final Dio _dio;
  final SignatureVerifier _verifier;

  Future<List<SyncResult>> syncAllEnabled({
    bool force = false,
    bool verifySignatures = true,
    void Function(String repoName, String status)? onProgress,
  }) async {
    final repos = await _db.getEnabledRepositories();
    final results = <SyncResult>[];
    for (final repo in repos) {
      onProgress?.call(repo.name, 'Checking ${repo.name}…');
      final res = await syncRepository(
        repo,
        force: force,
        verifySignatures: verifySignatures,
        onStatus: (status) => onProgress?.call(repo.name, status),
      );
      results.add(res);
    }
    return results;
  }

  Future<SyncResult> syncRepository(
    Repository repo, {
    bool force = false,
    bool verifySignatures = true,
    void Function(String status)? onStatus,
  }) async {
    final sw = Stopwatch()..start();
    final baseUrl = repo.url.endsWith('/')
        ? repo.url.substring(0, repo.url.length - 1)
        : repo.url;
    final indexJarUrl = '$baseUrl/index-v1.jar';

    String? tempJarPath;
    try {
      await _markSyncStatus(repo.id, 'syncing', null);
      onStatus?.call('Downloading index…');

      final headers = <String, String>{};
      if (!force && repo.appCount > 0) {
        if (repo.etag != null && repo.etag!.isNotEmpty) {
          headers['If-None-Match'] = repo.etag!;
        } else if (repo.lastModifiedHeader != null &&
            repo.lastModifiedHeader!.isNotEmpty) {
          headers['If-Modified-Since'] = repo.lastModifiedHeader!;
        }
      }

      List<int> jarBytes;
      String? etag;
      String? lastMod;
      int? statusCode;

      if (PlatformFileOps.supportsLocalFiles) {
        final cacheDir = await PlatformFileOps.getCacheSubdir('nova_repo_indexes');
        tempJarPath = p.join(cacheDir, '${repo.id}_index-v1.jar');

        final response = await _dio.download(
          indexJarUrl,
          tempJarPath,
          options: Options(
            headers: headers,
            responseType: ResponseType.stream,
            receiveTimeout: const Duration(minutes: 3),
            validateStatus: (status) =>
                status != null &&
                (status == 304 || (status >= 200 && status < 300)),
          ),
        );
        statusCode = response.statusCode;
        etag = response.headers.value('etag');
        lastMod = response.headers.value('last-modified');

        if (statusCode == 304) {
          return _markNotModified(repo, sw);
        }

        // Verify signed index-v1.jar
        String? verifiedFingerprint;
        var signatureVerified = false;
        if (verifySignatures) {
          onStatus?.call('Verifying signature…');
          final sigResult = await _verifier.verifyIndexJar(
            jarPath: tempJarPath,
            expectedFingerprint: repo.fingerprint,
          );
          if (!sigResult.verified) {
            final errMsg = sigResult.error ??
                'Repository signing certificate verification failed';
            await _markSyncStatus(repo.id, 'error', errMsg);
            sw.stop();
            return SyncResult(
              repoId: repo.id,
              repoName: repo.name,
              success: false,
              signatureVerified: false,
              errorMessage: errMsg,
              duration: sw.elapsed,
            );
          }
          signatureVerified = true;
          verifiedFingerprint = sigResult.fingerprintSha256;
        }

        jarBytes = await PlatformFileOps.readBytes(tempJarPath);
        return await _parseAndSave(
          repo: repo,
          baseUrl: baseUrl,
          jarBytes: jarBytes,
          etag: etag,
          lastMod: lastMod,
          signatureVerified: signatureVerified,
          verifiedFingerprint: verifiedFingerprint,
          sw: sw,
          onStatus: onStatus,
        );
      } else {
        // Web/Chrome path: fetch index bytes directly.
        final response = await _dio.get<List<int>>(
          indexJarUrl,
          options: Options(
            headers: headers,
            responseType: ResponseType.bytes,
            receiveTimeout: const Duration(minutes: 3),
            validateStatus: (status) =>
                status != null &&
                (status == 304 || (status >= 200 && status < 300)),
          ),
        );
        statusCode = response.statusCode;
        etag = response.headers.value('etag');
        lastMod = response.headers.value('last-modified');

        if (statusCode == 304) {
          return _markNotModified(repo, sw);
        }

        jarBytes = response.data ?? const [];
        String? verifiedFingerprint;
        var signatureVerified = false;
        if (verifySignatures) {
          onStatus?.call('Verifying signature structure…');
          final sigResult = _verifier.verifyIndexJarBytes(
            bytes: jarBytes,
            expectedFingerprint: repo.fingerprint,
          );
          if (!sigResult.verified) {
            final errMsg = sigResult.error ??
                'Repository signing certificate verification failed';
            await _markSyncStatus(repo.id, 'error', errMsg);
            sw.stop();
            return SyncResult(
              repoId: repo.id,
              repoName: repo.name,
              success: false,
              signatureVerified: false,
              errorMessage: errMsg,
              duration: sw.elapsed,
            );
          }
          signatureVerified = true;
          verifiedFingerprint = sigResult.fingerprintSha256;
        }

        return await _parseAndSave(
          repo: repo,
          baseUrl: baseUrl,
          jarBytes: jarBytes,
          etag: etag,
          lastMod: lastMod,
          signatureVerified: signatureVerified,
          verifiedFingerprint: verifiedFingerprint,
          sw: sw,
          onStatus: onStatus,
        );
      }
    } on DioException catch (e) {
      final message = _friendlyDioError(e);
      await _markSyncStatus(repo.id, 'error', message);
      AppLogger.warn('Sync', 'DioException syncing ${repo.name}: $message');
      sw.stop();
      return SyncResult(
        repoId: repo.id,
        repoName: repo.name,
        success: false,
        errorMessage: message,
        duration: sw.elapsed,
      );
    } catch (e, st) {
      final message = e.toString();
      await _markSyncStatus(repo.id, 'error', message);
      AppLogger.error('Sync', 'Failed syncing ${repo.name}', e, st);
      sw.stop();
      return SyncResult(
        repoId: repo.id,
        repoName: repo.name,
        success: false,
        errorMessage: message,
        duration: sw.elapsed,
      );
    } finally {
      if (tempJarPath != null) {
        await PlatformFileOps.deleteIfExists(tempJarPath);
      }
    }
  }

  Future<SyncResult> _markNotModified(Repository repo, Stopwatch sw) async {
    await (_db.update(_db.repositories)..where((r) => r.id.equals(repo.id)))
        .write(
      RepositoriesCompanion(
        lastSyncedAt: Value(DateTime.now().millisecondsSinceEpoch),
        lastSyncStatus: const Value('ok'),
        lastSyncError: const Value(null),
      ),
    );
    sw.stop();
    AppLogger.info('Sync', '${repo.name} is up to date (304 Not Modified)');
    return SyncResult(
      repoId: repo.id,
      repoName: repo.name,
      success: true,
      notModified: true,
      appCount: repo.appCount,
      signatureVerified: repo.verifiedFingerprint != null,
      verifiedFingerprint: repo.verifiedFingerprint,
      duration: sw.elapsed,
    );
  }

  Future<SyncResult> _parseAndSave({
    required Repository repo,
    required String baseUrl,
    required List<int> jarBytes,
    required String? etag,
    required String? lastMod,
    required bool signatureVerified,
    required String? verifiedFingerprint,
    required Stopwatch sw,
    void Function(String status)? onStatus,
  }) async {
    onStatus?.call('Parsing catalog…');
    final request = IndexParseRequest(
      repoId: repo.id,
      repoName: repo.name,
      repoUrl: baseUrl,
      jarOrJsonBytes: jarBytes,
      isJar: true,
    );

    final parsed = kIsWeb
        ? FDroidIndexParser.parse(request)
        : await compute(FDroidIndexParser.parse, request);

    onStatus?.call('Saving ${parsed.appRows.length} apps…');

    await _db.replaceRepositoryCatalog(
      repoId: repo.id,
      appRows: parsed.appRows,
      versionRows: parsed.versionRows,
      repoUpdate: RepositoriesCompanion(
        name: Value(repo.isDefault ? repo.name : parsed.repoName),
        description: Value(
          parsed.repoDescription.isNotEmpty
              ? parsed.repoDescription
              : repo.description,
        ),
        verifiedFingerprint: Value(
          verifiedFingerprint != null
              ? Formatters.normalizeFingerprint(verifiedFingerprint)
              : repo.verifiedFingerprint,
        ),
        fingerprint: Value(
          repo.fingerprint ??
              (verifiedFingerprint != null
                  ? Formatters.normalizeFingerprint(verifiedFingerprint)
                  : null),
        ),
        lastSyncedAt: Value(DateTime.now().millisecondsSinceEpoch),
        repoTimestamp: Value(parsed.repoTimestamp),
        lastSyncStatus: const Value('ok'),
        lastSyncError: const Value(null),
        etag: Value(etag),
        lastModifiedHeader: Value(lastMod),
        appCount: Value(parsed.appRows.length),
        indexFormat: Value(parsed.format),
      ),
    );

    sw.stop();
    AppLogger.info(
      'Sync',
      'Synced ${repo.name}: ${parsed.appRows.length} apps, '
          '${parsed.versionRows.length} versions in ${sw.elapsed.inSeconds}s',
    );
    return SyncResult(
      repoId: repo.id,
      repoName: repo.name,
      success: true,
      appCount: parsed.appRows.length,
      signatureVerified: signatureVerified,
      verifiedFingerprint: verifiedFingerprint,
      duration: sw.elapsed,
    );
  }

  Future<Repository> addCustomRepository({
    required String rawUrl,
    String? name,
    String? fingerprint,
  }) async {
    var cleanUrl = rawUrl.trim();
    if (!cleanUrl.startsWith('http://') && !cleanUrl.startsWith('https://')) {
      cleanUrl = 'https://$cleanUrl';
    }
    if (cleanUrl.endsWith('/')) {
      cleanUrl = cleanUrl.substring(0, cleanUrl.length - 1);
    }
    final uri = Uri.tryParse(cleanUrl);
    if (uri == null || uri.host.isEmpty) {
      throw const FormatException('Please enter a valid repository URL.');
    }

    String? resolvedFingerprint = fingerprint?.trim();
    if ((resolvedFingerprint == null || resolvedFingerprint.isEmpty) &&
        uri.queryParameters.containsKey('fingerprint')) {
      resolvedFingerprint = uri.queryParameters['fingerprint'];
    }
    if (resolvedFingerprint != null && resolvedFingerprint.isNotEmpty) {
      resolvedFingerprint = Formatters.normalizeFingerprint(resolvedFingerprint);
    } else {
      resolvedFingerprint = null;
    }

    final cleanBase = Uri(
      scheme: uri.scheme,
      host: uri.host,
      port: uri.hasPort ? uri.port : null,
      path: uri.path,
    ).toString();

    final id = 'custom-${cleanBase.hashCode.abs()}';
    final displayName =
        (name != null && name.trim().isNotEmpty) ? name.trim() : uri.host;

    await _db.into(_db.repositories).insertOnConflictUpdate(
          RepositoriesCompanion(
            id: Value(id),
            name: Value(displayName),
            url: Value(cleanBase),
            description: Value('Custom repository at ${uri.host}'),
            fingerprint: Value(resolvedFingerprint),
            enabled: const Value(true),
            isDefault: const Value(false),
            priority: const Value(50),
          ),
        );

    final created = await _db.getRepositoryById(id);
    if (created == null) {
      throw StateError('Failed to persist repository.');
    }
    return created;
  }

  Future<void> _markSyncStatus(String repoId, String status, String? error) {
    return (_db.update(_db.repositories)..where((r) => r.id.equals(repoId)))
        .write(
      RepositoriesCompanion(
        lastSyncStatus: Value(status),
        lastSyncError: Value(error),
      ),
    );
  }

  String _friendlyDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out while contacting repository.';
      case DioExceptionType.connectionError:
        return kIsWeb
            ? 'Blocked by browser CORS or unreachable host. Full direct sync works on Android/desktop.'
            : 'No internet connection or repository host unreachable.';
      case DioExceptionType.badResponse:
        return 'Server returned HTTP ${e.response?.statusCode ?? 'error'}.';
      case DioExceptionType.cancel:
        return 'Synchronization cancelled.';
      default:
        return e.message ?? 'Network error occurred.';
    }
  }
}
