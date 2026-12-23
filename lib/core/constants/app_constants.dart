/// Application-wide constants including default F-Droid compatible
/// repositories and their official SHA-256 signing certificate fingerprints.
class AppConstants {
  AppConstants._();

  static const String appName = 'Nova Store';
  static const String appTagline = 'Open-Source Android App Marketplace';
  static const String userAgent = 'NovaStore/1.0 (Android; Flutter; F-Droid)';

  static const String platformChannel = 'com.novastore.nova_store/platform';
  static const String installerEventChannel =
      'com.novastore.nova_store/installer_events';

  static const String backgroundSyncTaskName = 'nova_store_repo_sync';
  static const String backgroundSyncUniqueName = 'nova_store_periodic_sync';

  /// Official F-Droid main repository.
  /// Fingerprint source: https://f-droid.org/docs/Signing_Keys/
  static const String fdroidRepoId = 'fdroid-official';
  static const String fdroidRepoName = 'F-Droid';
  static const String fdroidRepoUrl = 'https://f-droid.org/repo';
  static const String fdroidFingerprint =
      '43238D512C1E5EB2D6569F4A3AFBF5523418B82E0A3ED1552770ABB9A9C9CCAB';
  static const String fdroidDescription =
      'The official F-Droid repository of free and open-source Android apps.';

  /// Official IzzyOnDroid F-Droid repository.
  /// Fingerprint source: https://apt.izzysoft.de/fdroid/repo
  static const String izzyRepoId = 'izzyondroid-official';
  static const String izzyRepoName = 'IzzyOnDroid';
  static const String izzyRepoUrl = 'https://apt.izzysoft.de/fdroid/repo';
  static const String izzyFingerprint =
      '3BF0D6ABFEAE2F401707B6D966BE743BF0EEE49C2561B9BA39073711F628937A';
  static const String izzyDescription =
      'Curated repository of open-source apps maintained by IzzyOnDroid.';

  /// Built-in default repositories seeded on first launch.
  static const List<DefaultRepoSeed> defaultRepositories = [
    DefaultRepoSeed(
      id: fdroidRepoId,
      name: fdroidRepoName,
      url: fdroidRepoUrl,
      fingerprint: fdroidFingerprint,
      description: fdroidDescription,
      priority: 1,
    ),
    DefaultRepoSeed(
      id: izzyRepoId,
      name: izzyRepoName,
      url: izzyRepoUrl,
      fingerprint: izzyFingerprint,
      description: izzyDescription,
      priority: 2,
    ),
  ];

  /// Standard F-Droid categories used for icons and quick chips.
  static const List<String> featuredCategories = [
    'Internet',
    'Security',
    'Multimedia',
    'System',
    'Connectivity',
    'Reading',
    'Navigation',
    'Graphics',
    'Games',
    'Writing',
    'Development',
    'Money',
    'Science & Education',
    'Time',
    'Phone & SMS',
  ];

  /// SharedPreferences keys
  static const String prefThemeMode = 'theme_mode';
  static const String prefThemeVariant = 'theme_variant';
  static const String prefDynamicColor = 'dynamic_color';
  static const String prefAutoSyncEnabled = 'auto_sync_enabled';
  static const String prefSyncIntervalHours = 'sync_interval_hours';
  static const String prefWifiOnly = 'wifi_only_sync';
  static const String prefAutoCheckUpdates = 'auto_check_updates';
  static const String prefKeepDownloadedApks = 'keep_downloaded_apks';
  static const String prefVerifySignatures = 'verify_signatures';
  static const String prefIncludeIncompatible = 'include_incompatible';
  static const String prefDefaultRepoFilter = 'default_repo_filter';
}

class DefaultRepoSeed {
  const DefaultRepoSeed({
    required this.id,
    required this.name,
    required this.url,
    required this.fingerprint,
    required this.description,
    required this.priority,
  });

  final String id;
  final String name;
  final String url;
  final String fingerprint;
  final String description;
  final int priority;
}
