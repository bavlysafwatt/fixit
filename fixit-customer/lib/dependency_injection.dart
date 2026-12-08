import 'package:get_it/get_it.dart';

import 'core/api/api_consumer.dart';
import 'core/api/dio_consumer.dart';
import 'core/helpers/secure_storage_helper.dart';
import 'core/localization/locale_cubit.dart';
import 'core/routing/app_router.dart';
import 'core/theme/theme_cubit.dart';
import 'features/splash/data/datasources/splash_session_data_source.dart';
import 'features/splash/data/repositories/splash_repository_impl.dart';
import 'features/splash/domain/repositories/splash_repository.dart';
import 'features/splash/domain/usecases/get_initial_destination.dart';
import 'features/splash/presentation/cubit/splash_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Core
  getIt.registerLazySingleton<SecureStorageHelper>(() => SecureStorageHelper());
  getIt.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(getIt<SecureStorageHelper>()),
  );
  getIt.registerLazySingleton<AppRouter>(() => AppRouter());
  getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
  getIt.registerLazySingleton<LocaleCubit>(() => LocaleCubit());

  // Splash
  getIt.registerLazySingleton<SplashSessionDataSource>(
    () => SplashSessionDataSource(getIt<SecureStorageHelper>()),
  );
  getIt.registerLazySingleton<SplashRepository>(
    () => SplashRepositoryImpl(getIt<SplashSessionDataSource>()),
  );
  getIt.registerLazySingleton<GetInitialDestination>(
    () => GetInitialDestination(getIt<SplashRepository>()),
  );
  getIt.registerFactory<SplashCubit>(
    () => SplashCubit(getIt<GetInitialDestination>()),
  );
}
