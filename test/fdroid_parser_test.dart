import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:nova_store/core/utils/formatters.dart';
import 'package:nova_store/data/services/fdroid_index_parser.dart';

void main() {
  group('FDroidIndexParser', () {
    test('parses index-v1.json accurately', () {
      final sampleV1 = jsonEncode({
        'repo': {
          'name': 'F-Droid',
          'description': 'Official repo',
          'timestamp': 1700000000000,
        },
        'apps': [
          {
            'packageName': 'org.example.novaapp',
            'name': 'Nova Demo',
            'summary': 'Fast open-source note taking app for Android',
            'authorName': 'Nova Team',
            'categories': ['Writing', 'Productivity'],
            'license': 'GPL-3.0-only',
            'sourceCode': 'https://github.com/example/novaapp',
            'webSite': 'https://example.org',
            'icon': 'org.example.novaapp.10.png',
            'added': 1690000000000,
            'lastUpdated': 1700000000000,
            'suggestedVersionCode': 10,
            'localized': {
              'en-US': {
                'name': 'Nova Notes',
                'summary': 'Fast open-source note taking app for Android',
                'description': '<p>Private local notes.</p>',
                'whatsNew': 'Added dark mode and sync.',
                'phoneScreenshots': ['1.png', '2.png'],
              },
            },
          },
        ],
        'packages': {
          'org.example.novaapp': [
            {
              'versionName': '1.0.0',
              'versionCode': 9,
              'apkName': 'org.example.novaapp_9.apk',
              'hash': 'aaa111',
              'hashType': 'sha256',
              'size': 2048000,
              'minSdkVersion': 24,
              'uses-permission': [
                ['android.permission.INTERNET', null],
              ],
            },
            {
              'versionName': '1.1.0',
              'versionCode': 10,
              'apkName': 'org.example.novaapp_10.apk',
              'hash': 'bbb222',
              'hashType': 'sha256',
              'size': 3145728,
              'minSdkVersion': 26,
              'targetSdkVersion': 34,
              'uses-permission': [
                ['android.permission.INTERNET', null],
              ],
            },
          ],
        },
      });

      final parsed = FDroidIndexParser.parse(
        IndexParseRequest(
          repoId: 'fdroid-official',
          repoName: 'F-Droid',
          repoUrl: 'https://f-droid.org/repo',
          jarOrJsonBytes: utf8.encode(sampleV1),
          isJar: false,
        ),
      );

      expect(parsed.format, 'v1');
      expect(parsed.appRows.length, 1);
      expect(parsed.versionRows.length, 2);

      final app = parsed.appRows.first;
      expect(app.name.value, 'Nova Notes');
      expect(app.latestVersionCode.value, 10);
      expect(app.latestVersionName.value, '1.1.0');
      expect(app.latestSizeBytes.value, 3145728);
      expect(app.minSdkVersion.value, 26);
      expect(app.isFeatured.value, isTrue);
      expect(
        app.iconUrl.value,
        'https://f-droid.org/repo/icons/org.example.novaapp.10.png',
      );
      expect(app.changelog.value, 'Added dark mode and sync.');
    });

    test('parses index-v2.json accurately', () {
      final sampleV2 = jsonEncode({
        'repo': {
          'name': {'en-US': 'IzzyOnDroid'},
          'description': {'en-US': 'Curated FOSS apps'},
          'timestamp': 1701000000000,
        },
        'packages': {
          'de.example.reader': {
            'metadata': {
              'name': {'en-US': 'Libre Reader'},
              'summary': {'en-US': 'Minimal EPUB and PDF reader'},
              'authorName': 'Izzy Dev',
              'categories': ['Reading'],
              'license': 'MIT',
              'sourceCode': 'https://codeberg.org/example/reader',
              'added': 1695000000000,
              'lastUpdated': 1701000000000,
            },
            'versions': {
              'hash-v2': {
                'added': 1701000000000,
                'file': {
                  'name': '/reader_20.apk',
                  'sha256': 'deadbeef',
                  'size': 5242880,
                },
                'manifest': {
                  'versionName': '2.0.0',
                  'versionCode': 20,
                  'usesSdk': {'minSdkVersion': 23, 'targetSdkVersion': 34},
                  'usesPermission': [
                    {'name': 'android.permission.READ_EXTERNAL_STORAGE'},
                  ],
                },
                'whatsNew': {'en-US': 'Material 3 redesign.'},
              },
            },
          },
        },
      });

      final parsed = FDroidIndexParser.parse(
        IndexParseRequest(
          repoId: 'izzyondroid-official',
          repoName: 'IzzyOnDroid',
          repoUrl: 'https://apt.izzysoft.de/fdroid/repo',
          jarOrJsonBytes: utf8.encode(sampleV2),
          isJar: false,
        ),
      );

      expect(parsed.format, 'v2');
      expect(parsed.appRows.length, 1);
      expect(parsed.versionRows.length, 1);
      expect(parsed.appRows.first.name.value, 'Libre Reader');
      expect(parsed.appRows.first.latestVersionName.value, '2.0.0');
      expect(parsed.appRows.first.changelog.value, 'Material 3 redesign.');
    });
  });

  group('Formatters', () {
    test('formats byte sizes and fingerprints', () {
      expect(Formatters.bytes(0), '—');
      expect(Formatters.bytes(512), '512 B');
      expect(Formatters.bytes(1024 * 1024 * 5), '5.0 MB');
      expect(Formatters.androidSdkName(34), 'Android 14');
      expect(
        Formatters.normalizeFingerprint('aa:bb cc:dd'),
        'AABBCCDD',
      );
    });
  });
}
