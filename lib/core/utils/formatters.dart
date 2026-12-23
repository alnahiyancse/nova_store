import 'package:intl/intl.dart';

/// Utility formatters for file sizes, download speeds, dates, and strings.
class Formatters {
  Formatters._();

  static final DateFormat _shortDate = DateFormat.yMMMd();
  static final DateFormat _dateTime = DateFormat.yMMMd().add_Hm();
  static final NumberFormat _compactNumber = NumberFormat.compact();

  /// Formats a byte count into a human-readable string (e.g., `12.4 MB`).
  static String bytes(int? value) {
    if (value == null || value <= 0) return '—';
    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    var size = value.toDouble();
    var unitIndex = 0;
    while (size >= 1024 && unitIndex < units.length - 1) {
      size /= 1024;
      unitIndex++;
    }
    final decimals = unitIndex == 0 ? 0 : (size >= 100 ? 0 : 1);
    return '${size.toStringAsFixed(decimals)} ${units[unitIndex]}';
  }

  /// Formats a transfer rate in bytes/second (e.g., `4.2 MB/s`).
  static String speed(double bytesPerSecond) {
    if (bytesPerSecond <= 0) return '0 B/s';
    return '${bytes(bytesPerSecond.round())}/s';
  }

  /// Formats a Unix timestamp in milliseconds to a short localized date.
  static String dateFromMillis(int? millis) {
    if (millis == null || millis <= 0) return 'Unknown';
    return _shortDate.format(DateTime.fromMillisecondsSinceEpoch(millis));
  }

  /// Formats a Unix timestamp in milliseconds with time.
  static String dateTimeFromMillis(int? millis) {
    if (millis == null || millis <= 0) return 'Never';
    return _dateTime.format(DateTime.fromMillisecondsSinceEpoch(millis));
  }

  /// Formats a relative time string (e.g., `5m ago`, `2d ago`).
  static String relativeTime(int? millis) {
    if (millis == null || millis <= 0) return 'Never';
    final now = DateTime.now();
    final dt = DateTime.fromMillisecondsSinceEpoch(millis);
    final diff = now.difference(dt);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return _shortDate.format(dt);
  }

  static String compactInt(int value) => _compactNumber.format(value);

  /// Maps Android API level to a human-readable Android version string.
  static String androidSdkName(int? apiLevel) {
    if (apiLevel == null || apiLevel <= 0) return 'Any';
    const mapping = <int, String>{
      21: '5.0',
      22: '5.1',
      23: '6.0',
      24: '7.0',
      25: '7.1',
      26: '8.0',
      27: '8.1',
      28: '9',
      29: '10',
      30: '11',
      31: '12',
      32: '12L',
      33: '13',
      34: '14',
      35: '15',
      36: '16',
    };
    return 'Android ${mapping[apiLevel] ?? 'API $apiLevel'}';
  }

  /// Normalizes a SHA-256 fingerprint by removing colons/spaces and uppercasing.
  static String normalizeFingerprint(String raw) {
    return raw.replaceAll(RegExp(r'[\s:]'), '').toUpperCase();
  }

  /// Groups a hex fingerprint into 4-char blocks for readability.
  static String formatFingerprint(String? raw) {
    if (raw == null || raw.isEmpty) return 'Not pinned';
    final clean = normalizeFingerprint(raw);
    final buf = StringBuffer();
    for (var i = 0; i < clean.length; i += 4) {
      if (i > 0) buf.write(' ');
      final end = (i + 4 > clean.length) ? clean.length : i + 4;
      buf.write(clean.substring(i, end));
    }
    return buf.toString();
  }

  /// Extracts a clean display name from a package ID when metadata is absent.
  static String packageToLabel(String packageName) {
    final segments = packageName.split('.');
    if (segments.isEmpty) return packageName;
    final last = segments.last;
    if (last.isEmpty) return packageName;
    return last[0].toUpperCase() + last.substring(1);
  }
}
