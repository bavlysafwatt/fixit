import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../helpers/secure_storage_helper.dart';
import 'end_points.dart';

/// Keeps the access token fresh. Shared by HTTP and Socket.IO so both use the
/// same single-flight refresh (one refresh at a time, rotated tokens saved).
class TokenRefresher {
  TokenRefresher(this._secureStorage)
      : _dio = Dio(
          BaseOptions(
            baseUrl: dotenv.get(
              'API_BASE_URL',
              fallback: 'http://localhost:3000/api/v1',
            ),
          ),
        );

  final SecureStorageHelper _secureStorage;
  final Dio _dio;

  Future<String?>? _refreshing;

  /// Returns a valid access token, refreshing it first if it expired.
  Future<String?> ensureValidAccessToken() async {
    final token = await _secureStorage.readAccessToken();

    if (token == null || token.isEmpty) {
      return null;
    }

    if (!_isExpired(token)) {
      return token;
    }

    return refresh();
  }

  /// Forces a refresh. Returns the new access token, or null on failure.
  Future<String?> refresh() {
    return _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);
  }

  bool _isExpired(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) {
        return true;
      }

      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      ) as Map<String, dynamic>;
      final exp = payload['exp'];

      if (exp is! int) {
        return false;
      }

      final expiresAt = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      return DateTime.now().isAfter(expiresAt.subtract(const Duration(seconds: 30)));
    } catch (_) {
      return true;
    }
  }

  Future<String?> _doRefresh() async {
    final refreshToken = await _secureStorage.readRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      return null;
    }

    try {
      final response = await _dio.post(
        EndPoints.refresh,
        data: {'refreshToken': refreshToken},
      );

      final data = response.data['data'] as Map<String, dynamic>;
      final accessToken = data['accessToken'] as String;
      final newRefreshToken = data['refreshToken'] as String;

      await _secureStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: newRefreshToken,
      );

      return accessToken;
    } catch (_) {
      await _secureStorage.clearTokens();
      return null;
    }
  }
}
