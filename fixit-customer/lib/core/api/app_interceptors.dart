import 'package:dio/dio.dart';

import '../helpers/secure_storage_helper.dart';
import 'end_points.dart';
import 'status_code.dart';

/// Attaches the access token to every request and refreshes it once on 401.
class AppInterceptors extends Interceptor {
  AppInterceptors(this._secureStorage, this._dio);

  final SecureStorageHelper _secureStorage;
  final Dio _dio;

  /// Shared between concurrent 401s so only one refresh runs at a time.
  Future<bool>? _refreshOperation;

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

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final requestOptions = err.requestOptions;
    final isUnauthorized = err.response?.statusCode == StatusCode.unauthorized;
    final isAuthPath = requestOptions.path.contains(EndPoints.refresh) ||
        requestOptions.path.contains(EndPoints.login) ||
        requestOptions.path.contains(EndPoints.register);
    final alreadyRetried = requestOptions.extra['retried'] == true;

    if (!isUnauthorized || isAuthPath || alreadyRetried) {
      return handler.next(err);
    }

    final refreshed = await (_refreshOperation ??=
        _refreshTokens().whenComplete(() => _refreshOperation = null));

    if (!refreshed) {
      await _secureStorage.clearTokens();
      return handler.next(err);
    }

    try {
      final accessToken = await _secureStorage.readAccessToken();
      requestOptions.extra['retried'] = true;
      requestOptions.headers['Authorization'] = 'Bearer $accessToken';

      final response = await _dio.fetch(requestOptions);
      return handler.resolve(response);
    } on DioException catch (retryError) {
      return handler.next(retryError);
    }
  }

  Future<bool> _refreshTokens() async {
    final refreshToken = await _secureStorage.readRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      return false;
    }

    try {
      // A bare Dio instance avoids re-entering this interceptor.
      final refreshDio = Dio(BaseOptions(baseUrl: _dio.options.baseUrl));

      final response = await refreshDio.post(
        EndPoints.refresh,
        data: {'refreshToken': refreshToken},
      );

      final data = response.data['data'] as Map<String, dynamic>;

      await _secureStorage.saveTokens(
        accessToken: data['accessToken'] as String,
        refreshToken: data['refreshToken'] as String,
      );

      return true;
    } catch (_) {
      return false;
    }
  }
}
