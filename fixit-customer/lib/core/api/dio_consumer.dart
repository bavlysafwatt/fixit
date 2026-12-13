import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../error/exceptions.dart';
import '../helpers/secure_storage_helper.dart';
import 'api_consumer.dart';
import 'app_interceptors.dart';
import 'status_code.dart';
import 'token_refresher.dart';

class DioConsumer implements ApiConsumer {
  DioConsumer(this._secureStorage, this._tokenRefresher)
      : _dio = Dio(
          BaseOptions(
            baseUrl: dotenv.get(
              'API_BASE_URL',
              fallback: 'http://localhost:3000/api/v1',
            ),
            connectTimeout: const Duration(seconds: 15),
            receiveTimeout: const Duration(seconds: 30),
            headers: {'Content-Type': 'application/json'},
          ),
        ) {
    _dio.interceptors.add(
      AppInterceptors(_secureStorage, _tokenRefresher, _dio),
    );
  }

  final Dio _dio;
  final SecureStorageHelper _secureStorage;
  final TokenRefresher _tokenRefresher;

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (error) {
      throw _handleDioException(error);
    }
  }

  @override
  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (error) {
      throw _handleDioException(error);
    }
  }

  @override
  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (error) {
      throw _handleDioException(error);
    }
  }

  @override
  Future<dynamic> patch(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.patch(
        path,
        data: body,
        queryParameters: queryParameters,
      );
      return response.data;
    } on DioException catch (error) {
      throw _handleDioException(error);
    }
  }

  @override
  Future<dynamic> delete(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.delete(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (error) {
      throw _handleDioException(error);
    }
  }

  @override
  Future<dynamic> uploadFile(
    String path,
    String filePath, {
    Map<String, dynamic>? headers,
  }) async {
    try {
      final formData = FormData.fromMap({
        'photo': await MultipartFile.fromFile(filePath),
      });
      final response = await _dio.post(
        path,
        data: formData,
        options: Options(
          headers: headers,
          contentType: 'multipart/form-data',
        ),
      );
      return response.data;
    } on DioException catch (error) {
      throw _handleDioException(error);
    }
  }

  GenericException _handleDioException(DioException error) {
    final response = error.response;

    if (response != null) {
      final message = _extractErrorMessage(response.data);

      switch (response.statusCode) {
        case StatusCode.badRequest:
          return BadRequestException(message: message);
        case StatusCode.unauthorized:
          return UnauthorizedException(message: message);
        case StatusCode.forbidden:
          return UnauthorizedException(message: message);
        case StatusCode.notFound:
          return NotFoundException(message: message);
        case StatusCode.conflict:
          return ConflictException(message: message);
        case StatusCode.tooManyRequests:
          return TooManyRequestsException(message);
        case StatusCode.internalServerError:
          return InternalServerErrorException(message);
        default:
          return FetchDataException(message);
      }
    }

    if (error.type == DioExceptionType.connectionError ||
        error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return const NoInternetConnectionException();
    }

    return FetchDataException(error.message);
  }

  String? _extractErrorMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final error = data['error'];

      if (error is Map<String, dynamic>) {
        final details = error['details'];

        if (details is List && details.isNotEmpty) {
          return details.join(', ');
        }

        return error['message']?.toString();
      }
    }

    return null;
  }
}
