import 'package:dio/dio.dart';

import '../helpers/secure_storage_helper.dart';

/// Attaches the access token to every request.
/// Automatic refresh-and-retry on 401 is completed in Phase 1.
class AppInterceptors extends Interceptor {
  AppInterceptors(this._secureStorage);

  final SecureStorageHelper _secureStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _secureStorage.readAccessToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}
