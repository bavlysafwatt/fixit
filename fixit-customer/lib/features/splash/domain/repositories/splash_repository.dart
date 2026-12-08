import '../entities/splash_destination.dart';

abstract interface class SplashRepository {
  Future<SplashDestination> getInitialDestination();
}
