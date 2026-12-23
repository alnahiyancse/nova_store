import 'package:dio/dio.dart';

import '../constants/app_constants.dart';

/// Configures the shared [Dio] HTTP client used for repository index sync,
/// icon/metadata fetches, and streaming APK downloads.
Dio createDioClient() {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(minutes: 2),
      sendTimeout: const Duration(seconds: 20),
      followRedirects: true,
      maxRedirects: 5,
      headers: const {
        'User-Agent': AppConstants.userAgent,
        'Accept-Encoding': 'gzip, deflate',
      },
      validateStatus: (status) => status != null && status < 500,
    ),
  );
}
