import 'package:dio/dio.dart';

import '../helpers/secure_storage_helper.dart';
import 'end_points.dart';
import 'status_code.dart';
import 'token_refresher.dart';

/// Attaches a valid access token to every request. If the token is expired it
/// is refreshed first, and a 401 still triggers one refresh-and-retry.
class AppInterceptors extends Interceptor {
  AppInterceptors(this._secureStorage, this._tokenRefresher, this._dio);

  final SecureStorageHelper _secureStorage;
  final TokenRefresher _tokenRefresher;
  final Dio _dio;

  bool _isAuthPath(String path) {
    return path.contains(EndPoints.refresh) ||
        path.contains(EndPoints.login) ||
        path.contains(EndPoints.register);
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!_isAuthPath(options.path)) {
      final token = await _tokenRefresher.ensureValidAccessToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final requestOptions = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == StatusCode.unauthorized;
    final alreadyRetried = requestOptions.extra['retried'] == true;

    if (!isUnauthorized || _isAuthPath(requestOptions.path) || alreadyRetried) {
      return handler.next(err);
    }

    final newAccessToken = await _tokenRefresher.refresh();

    if (newAccessToken == null) {
      await _secureStorage.clearTokens();
      return handler.next(err);
    }

    try {
      requestOptions.extra['retried'] = true;
      requestOptions.headers['Authorization'] = 'Bearer $newAccessToken';

      final response = await _dio.fetch(requestOptions);
      return handler.resolve(response);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    }
  }
}
