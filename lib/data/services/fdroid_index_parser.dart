import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:drift/drift.dart';

import '../../core/database/app_database.dart';

/// Parsed output from an F-Droid repository index (v1 JSON or v2 JSON).
class ParsedRepositoryIndex {
  const ParsedRepositoryIndex({
    required this.repoName,
    required this.repoDescription,
    required this.repoTimestamp,
    required this.format,
    required this.appRows,
    required this.versionRows,
  });

  final String repoName;
  final String repoDescription;
  final int repoTimestamp;
  final String format; // 'v1' or 'v2'
  final List<AppsCompanion> appRows;
  final List<AppVersionsCompanion> versionRows;
}

/// Input bundle passed to `Isolate.run` so large repository indexes
/// (F-Droid has 4,000+ apps) never block the Flutter UI thread.
class IndexParseRequest {
  const IndexParseRequest({
    required this.repoId,
    required this.repoName,
    required this.repoUrl,
    required this.jarOrJsonBytes,
    required this.isJar,
    this.preferredLocale = 'en-US',
  });

  final String repoId;
  final String repoName;
  final String repoUrl;
  final List<int> jarOrJsonBytes;
  final bool isJar;
  final String preferredLocale;
}

/// Parses real F-Droid `index-v1.jar` (`index-v1.json`) and `index-v2.json`
/// payloads completely off the UI thread.
class FDroidIndexParser {
  FDroidIndexParser._();

  /// Top-level entry point safe to invoke inside `Isolate.run`.
  static ParsedRepositoryIndex parse(IndexParseRequest request) {
    final String jsonString;
    if (request.isJar) {
      final archive = ZipDecoder().decodeBytes(request.jarOrJsonBytes);
      ArchiveFile? indexFile;
      for (final file in archive.files) {
        if (file.name == 'index-v1.json' || file.name.endsWith('/index-v1.json')) {
          indexFile = file;
          break;
        }
      }
      if (indexFile == null) {
        throw const FormatException(
          'Repository archive does not contain index-v1.json',
        );
      }
      final content = indexFile.content as List<int>;
      jsonString = utf8.decode(content, allowMalformed: true);
    } else {
      jsonString = utf8.decode(request.jarOrJsonBytes, allowMalformed: true);
    }

    final dynamic decoded = jsonDecode(jsonString);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid F-Droid index root JSON object');
    }

    // Detect index-v2 vs index-v1 (index-v1 always includes a top-level 'apps' list)
    if (!decoded.containsKey('apps') &&
        decoded.containsKey('packages') &&
        decoded['packages'] is Map<String, dynamic>) {
      return _parseV2(request, decoded);
    }
    return _parseV1(request, decoded);
  }

  static ParsedRepositoryIndex _parseV1(
    IndexParseRequest request,
    Map<String, dynamic> root,
  ) {
    final repoMap = _asMap(root['repo']);
    final baseUrl = _stripTrailingSlash(request.repoUrl);
    final repoName = (repoMap['name'] as String?)?.trim().isNotEmpty == true
        ? (repoMap['name'] as String).trim()
        : request.repoName;
    final repoDesc = (repoMap['description'] as String?) ?? '';
    final repoTimestamp = _asInt(repoMap['timestamp']);

    final rawApps = root['apps'] is List ? (root['apps'] as List) : const [];
    final rawPackages = _asMap(root['packages']);

    final appRows = <AppsCompanion>[];
    final versionRows = <AppVersionsCompanion>[];

    for (final raw in rawApps) {
      if (raw is! Map<String, dynamic>) continue;
      final pkg = (raw['packageName'] as String?)?.trim();
      if (pkg == null || pkg.isEmpty) continue;

      final localized = _asMap(raw['localized']);
      final loc = _pickLocale(localized, request.preferredLocale);

      final name = _firstNonEmpty([
        loc['name'] as String?,
        raw['name'] as String?,
        pkg,
      ]);
      final summary = _firstNonEmpty([
        loc['summary'] as String?,
        raw['summary'] as String?,
        '',
      ]);
      final description = _firstNonEmpty([
        loc['description'] as String?,
        raw['description'] as String?,
        summary,
      ]);
      final changelog = _firstNonEmpty([
        loc['whatsNew'] as String?,
        raw['changelog'] as String?,
      ]);

      final developer = _firstNonEmpty([
        raw['authorName'] as String?,
        raw['authorEmail'] as String?,
        'Open-Source Developer',
      ]);

      final categories = _asStringList(raw['categories']);
      final antiFeatures = _asStringList(raw['antiFeatures']);

      final iconName = (raw['icon'] as String?)?.trim();
      final locIcon = (loc['icon'] as String?)?.trim();
      String? iconUrl;
      if (iconName != null && iconName.isNotEmpty) {
        iconUrl = '$baseUrl/icons/$iconName';
      } else if (locIcon != null && locIcon.isNotEmpty) {
        iconUrl = '$baseUrl/$pkg/en-US/$locIcon';
      }

      // Extract screenshots from localized metadata when present
      final screenshots = <String>[];
      final locKey = _pickLocaleKey(localized, request.preferredLocale);
      final phoneShots = _asStringList(loc['phoneScreenshots']);
      if (phoneShots.isNotEmpty && locKey != null) {
        for (final shot in phoneShots.take(8)) {
          screenshots.add('$baseUrl/$pkg/$locKey/phoneScreenshots/$shot');
        }
      }

      final pkgList = rawPackages[pkg] is List
          ? (rawPackages[pkg] as List)
          : const [];

      var latestVersionCode = 0;
      var latestVersionName = '';
      var latestSizeBytes = 0;
      var minSdk = 0;
      var latestPermissions = const <String>[];
      final suggestedCode = _asInt(raw['suggestedVersionCode']);

      for (final verRaw in pkgList) {
        if (verRaw is! Map<String, dynamic>) continue;
        final vc = _asInt(verRaw['versionCode']);
        final vn = (verRaw['versionName'] as String?) ?? '$vc';
        final apkName = (verRaw['apkName'] as String?) ?? '';
        if (vc <= 0 || apkName.isEmpty) continue;

        final hash = (verRaw['hash'] as String?) ?? '';
        final hashType = (verRaw['hashType'] as String?) ?? 'sha256';
        final size = _asInt(verRaw['size']);
        final vMinSdk = _asInt(verRaw['minSdkVersion']);
        final vTargetSdk = _asInt(verRaw['targetSdkVersion']);
        final vAdded = _asInt(verRaw['added']);
        final signer = verRaw['signer'] as String?;
        final nativeCodes = _asStringList(verRaw['nativecode']);

        final perms = <String>[];
        if (verRaw['uses-permission'] is List) {
          for (final pItem in verRaw['uses-permission'] as List) {
            if (pItem is List && pItem.isNotEmpty && pItem.first is String) {
              perms.add(pItem.first as String);
            } else if (pItem is String) {
              perms.add(pItem);
            }
          }
        }

        versionRows.add(
          AppVersionsCompanion(
            repoId: Value(request.repoId),
            packageName: Value(pkg),
            versionCode: Value(vc),
            versionName: Value(vn),
            apkName: Value(apkName),
            hash: Value(hash),
            hashType: Value(hashType),
            sizeBytes: Value(size),
            minSdkVersion: Value(vMinSdk),
            targetSdkVersion: Value(vTargetSdk),
            permissionsJson: Value(jsonEncode(perms)),
            nativeCodesJson: Value(jsonEncode(nativeCodes)),
            addedAt: Value(vAdded),
            signer: Value(signer),
          ),
        );

        if (vc > latestVersionCode) {
          latestVersionCode = vc;
          latestVersionName = vn;
          latestSizeBytes = size;
          minSdk = vMinSdk;
          latestPermissions = perms;
        }
      }

      // Skip entries with no downloadable APK versions
      if (latestVersionCode == 0) continue;

      final addedAt = _asInt(raw['added']);
      final lastUpdatedAt = _asInt(raw['lastUpdated']);
      final isFeatured = screenshots.isNotEmpty &&
          antiFeatures.isEmpty &&
          summary.length > 18 &&
          (raw['sourceCode'] as String?)?.isNotEmpty == true;

      appRows.add(
        AppsCompanion(
          repoId: Value(request.repoId),
          repoName: Value(repoName),
          packageName: Value(pkg),
          name: Value(name),
          summary: Value(summary),
          description: Value(description),
          developer: Value(developer),
          categoriesJson: Value(jsonEncode(categories)),
          license: Value(
            _firstNonEmpty([raw['license'] as String?, 'Open Source']),
          ),
          website: Value(_nullIfEmpty(raw['webSite'] as String?)),
          sourceCode: Value(_nullIfEmpty(raw['sourceCode'] as String?)),
          issueTracker: Value(_nullIfEmpty(raw['issueTracker'] as String?)),
          changelog: Value(_nullIfEmpty(changelog)),
          donateUrl: Value(_nullIfEmpty(raw['donate'] as String?)),
          iconUrl: Value(iconUrl),
          screenshotsJson: Value(jsonEncode(screenshots)),
          antiFeaturesJson: Value(jsonEncode(antiFeatures)),
          addedAt: Value(addedAt),
          lastUpdatedAt: Value(lastUpdatedAt > 0 ? lastUpdatedAt : addedAt),
          latestVersionName: Value(latestVersionName),
          latestVersionCode: Value(latestVersionCode),
          latestSizeBytes: Value(latestSizeBytes),
          minSdkVersion: Value(minSdk),
          permissionsJson: Value(jsonEncode(latestPermissions)),
          suggestedVersionCode: Value(suggestedCode),
          isFeatured: Value(isFeatured),
        ),
      );
    }

    return ParsedRepositoryIndex(
      repoName: repoName,
      repoDescription: repoDesc,
      repoTimestamp: repoTimestamp,
      format: 'v1',
      appRows: appRows,
      versionRows: versionRows,
    );
  }

  static ParsedRepositoryIndex _parseV2(
    IndexParseRequest request,
    Map<String, dynamic> root,
  ) {
    final repoMap = _asMap(root['repo']);
    final baseUrl = _stripTrailingSlash(request.repoUrl);
    final repoName = _localizedString(repoMap['name'], request.preferredLocale)
            ?.trim()
            .isNotEmpty ==
        true
        ? _localizedString(repoMap['name'], request.preferredLocale)!.trim()
        : request.repoName;
    final repoDesc =
        _localizedString(repoMap['description'], request.preferredLocale) ?? '';
    final repoTimestamp = _asInt(repoMap['timestamp']);

    final packages = _asMap(root['packages']);
    final appRows = <AppsCompanion>[];
    final versionRows = <AppVersionsCompanion>[];

    packages.forEach((pkg, rawPkg) {
      if (rawPkg is! Map<String, dynamic>) return;
      final meta = _asMap(rawPkg['metadata']);
      final versions = _asMap(rawPkg['versions']);

      final name = _firstNonEmpty([
        _localizedString(meta['name'], request.preferredLocale),
        pkg,
      ]);
      final summary =
          _localizedString(meta['summary'], request.preferredLocale) ?? '';
      final description =
          _localizedString(meta['description'], request.preferredLocale) ??
              summary;
      final developer = _firstNonEmpty([
        meta['authorName'] as String?,
        meta['authorEmail'] as String?,
        'Open-Source Developer',
      ]);
      final categories = _asStringList(meta['categories']);
      final iconObj = _localizedMap(meta['icon'], request.preferredLocale);
      final iconPath = iconObj?['name'] as String?;
      final iconUrl = iconPath != null && iconPath.isNotEmpty
          ? '$baseUrl/${iconPath.startsWith('/') ? iconPath.substring(1) : iconPath}'
          : null;

      final screenshots = <String>[];
      final shotsMap = _asMap(meta['screenshots']);
      final phoneObj = _asMap(shotsMap['phone']);
      final phoneList =
          _localizedList(phoneObj, request.preferredLocale) ?? const [];
      for (final s in phoneList.take(8)) {
        if (s is Map<String, dynamic> && s['name'] is String) {
          final p = s['name'] as String;
          screenshots.add('$baseUrl/${p.startsWith('/') ? p.substring(1) : p}');
        }
      }

      var latestVersionCode = 0;
      var latestVersionName = '';
      var latestSizeBytes = 0;
      var minSdk = 0;
      var latestPermissions = const <String>[];
      String? changelog;
      var antiFeatures = <String>{};

      versions.forEach((verId, verRaw) {
        if (verRaw is! Map<String, dynamic>) return;
        final file = _asMap(verRaw['file']);
        final manifest = _asMap(verRaw['manifest']);
        final vc = _asInt(manifest['versionCode']);
        final vn = (manifest['versionName'] as String?) ?? '$vc';
        final apkName = (file['name'] as String?) ?? '';
        final sha256 = (file['sha256'] as String?) ?? '';
        final size = _asInt(file['size']);
        if (vc <= 0 || apkName.isEmpty) return;

        final usesSdk = _asMap(manifest['usesSdk']);
        final vMinSdk = _asInt(usesSdk['minSdkVersion']);
        final vTargetSdk = _asInt(usesSdk['targetSdkVersion']);
        final nativeCodes = _asStringList(manifest['nativecode']);
        final vAdded = _asInt(verRaw['added']);

        final perms = <String>[];
        if (manifest['usesPermission'] is List) {
          for (final pItem in manifest['usesPermission'] as List) {
            if (pItem is Map<String, dynamic> && pItem['name'] is String) {
              perms.add(pItem['name'] as String);
            }
          }
        }

        if (verRaw['antiFeatures'] is Map) {
          antiFeatures.addAll((verRaw['antiFeatures'] as Map).keys.cast<String>());
        }

        final signerObj = _asMap(manifest['signer']);
        final signerList = _asStringList(signerObj['sha256']);
        final signer = signerList.isNotEmpty ? signerList.first : null;

        versionRows.add(
          AppVersionsCompanion(
            repoId: Value(request.repoId),
            packageName: Value(pkg),
            versionCode: Value(vc),
            versionName: Value(vn),
            apkName: Value(apkName),
            hash: Value(sha256),
            hashType: const Value('sha256'),
            sizeBytes: Value(size),
            minSdkVersion: Value(vMinSdk),
            targetSdkVersion: Value(vTargetSdk),
            permissionsJson: Value(jsonEncode(perms)),
            nativeCodesJson: Value(jsonEncode(nativeCodes)),
            addedAt: Value(vAdded),
            signer: Value(signer),
          ),
        );

        if (vc > latestVersionCode) {
          latestVersionCode = vc;
          latestVersionName = vn;
          latestSizeBytes = size;
          minSdk = vMinSdk;
          latestPermissions = perms;
          changelog = _localizedString(verRaw['whatsNew'], request.preferredLocale);
        }
      });

      if (latestVersionCode == 0) return;

      final addedAt = _asInt(meta['added']);
      final lastUpdatedAt = _asInt(meta['lastUpdated']);
      final isFeatured = screenshots.isNotEmpty &&
          antiFeatures.isEmpty &&
          summary.length > 18 &&
          (meta['sourceCode'] as String?)?.isNotEmpty == true;

      appRows.add(
        AppsCompanion(
          repoId: Value(request.repoId),
          repoName: Value(repoName),
          packageName: Value(pkg),
          name: Value(name),
          summary: Value(summary),
          description: Value(description),
          developer: Value(developer),
          categoriesJson: Value(jsonEncode(categories)),
          license: Value(
            _firstNonEmpty([meta['license'] as String?, 'Open Source']),
          ),
          website: Value(_nullIfEmpty(meta['webSite'] as String?)),
          sourceCode: Value(_nullIfEmpty(meta['sourceCode'] as String?)),
          issueTracker: Value(_nullIfEmpty(meta['issueTracker'] as String?)),
          changelog: Value(_nullIfEmpty(changelog)),
          donateUrl: Value(_nullIfEmpty(meta['donate'] as String?)),
          iconUrl: Value(iconUrl),
          screenshotsJson: Value(jsonEncode(screenshots)),
          antiFeaturesJson: Value(jsonEncode(antiFeatures.toList())),
          addedAt: Value(addedAt),
          lastUpdatedAt: Value(lastUpdatedAt > 0 ? lastUpdatedAt : addedAt),
          latestVersionName: Value(latestVersionName),
          latestVersionCode: Value(latestVersionCode),
          latestSizeBytes: Value(latestSizeBytes),
          minSdkVersion: Value(minSdk),
          permissionsJson: Value(jsonEncode(latestPermissions)),
          suggestedVersionCode: Value(latestVersionCode),
          isFeatured: Value(isFeatured),
        ),
      );
    });

    return ParsedRepositoryIndex(
      repoName: repoName,
      repoDescription: repoDesc,
      repoTimestamp: repoTimestamp,
      format: 'v2',
      appRows: appRows,
      versionRows: versionRows,
    );
  }

  static Map<String, dynamic> _asMap(dynamic value) =>
      value is Map<String, dynamic> ? value : const {};

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static List<String> _asStringList(dynamic value) {
    if (value is List) {
      return value.whereType<String>().toList();
    }
    return const [];
  }

  static String? _pickLocaleKey(Map<String, dynamic> localized, String pref) {
    if (localized.isEmpty) return null;
    if (localized.containsKey(pref)) return pref;
    if (localized.containsKey('en-US')) return 'en-US';
    if (localized.containsKey('en')) return 'en';
    final enMatch = localized.keys.firstWhere(
      (k) => k.startsWith('en'),
      orElse: () => localized.keys.first,
    );
    return enMatch;
  }

  static Map<String, dynamic> _pickLocale(
    Map<String, dynamic> localized,
    String pref,
  ) {
    final key = _pickLocaleKey(localized, pref);
    if (key == null) return const {};
    return _asMap(localized[key]);
  }

  static String? _localizedString(dynamic field, String pref) {
    if (field is String) return field;
    if (field is Map<String, dynamic>) {
      final key = _pickLocaleKey(field, pref);
      if (key != null && field[key] is String) return field[key] as String;
    }
    return null;
  }

  static Map<String, dynamic>? _localizedMap(dynamic field, String pref) {
    if (field is Map<String, dynamic>) {
      final key = _pickLocaleKey(field, pref);
      if (key != null && field[key] is Map<String, dynamic>) {
        return field[key] as Map<String, dynamic>;
      }
    }
    return null;
  }

  static List<dynamic>? _localizedList(dynamic field, String pref) {
    if (field is Map<String, dynamic>) {
      final key = _pickLocaleKey(field, pref);
      if (key != null && field[key] is List) {
        return field[key] as List<dynamic>;
      }
    }
    return null;
  }

  static String _firstNonEmpty(List<String?> candidates) {
    for (final c in candidates) {
      if (c != null && c.trim().isNotEmpty) return c.trim();
    }
    return '';
  }

  static String? _nullIfEmpty(String? value) {
    if (value == null) return null;
    final t = value.trim();
    return t.isEmpty ? null : t;
  }

  static String _stripTrailingSlash(String url) =>
      url.endsWith('/') ? url.substring(0, url.length - 1) : url;
}
