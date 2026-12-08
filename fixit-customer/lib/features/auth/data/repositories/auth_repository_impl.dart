import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/helpers/secure_storage_helper.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remoteDataSource, this._secureStorage);

  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageHelper _secureStorage;

  @override
  Future<Either<GenericException, User>> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.login(
        phone: phone,
        password: password,
      );
      if (response.user.role != 'CUSTOMER') {
        return Left(UnauthorizedException());
      }
      await _saveSession(response.accessToken, response.refreshToken);
      return Right(response.user.toEntity());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, User>> register({
    required String name,
    required String phone,
    required String password,
  }) async {
    try {
      final response = await _remoteDataSource.register(
        name: name,
        phone: phone,
        password: password,
      );
      await _saveSession(response.accessToken, response.refreshToken);
      return Right(response.user.toEntity());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, Unit>> logout() async {
    try {
      final refreshToken = await _secureStorage.readRefreshToken();

      if (refreshToken != null && refreshToken.isNotEmpty) {
        await _remoteDataSource.logout(refreshToken: refreshToken);
      }
    } catch (_) {
      // Best effort: the local session is cleared even if the server call fails.
    } finally {
      await _secureStorage.clearTokens();
    }

    return const Right(unit);
  }

  Future<void> _saveSession(String accessToken, String refreshToken) {
    return _secureStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}
