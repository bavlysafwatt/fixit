import '../../../../core/helpers/secure_storage_helper.dart';

class SplashSessionDataSource {
  SplashSessionDataSource(this._secureStorage);

  final SecureStorageHelper _secureStorage;

  Future<bool> hasSession() => _secureStorage.hasSession();
}
