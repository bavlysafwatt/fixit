import '../datasources/splash_session_data_source.dart';
import '../../domain/entities/splash_destination.dart';
import '../../domain/repositories/splash_repository.dart';

class SplashRepositoryImpl implements SplashRepository {
  SplashRepositoryImpl(this._sessionDataSource);

  final SplashSessionDataSource _sessionDataSource;

  @override
  Future<SplashDestination> getInitialDestination() async {
    final hasSession = await _sessionDataSource.hasSession();

    return hasSession ? SplashDestination.home : SplashDestination.login;
  }
}
