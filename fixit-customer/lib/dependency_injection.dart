import 'package:get_it/get_it.dart';

import 'core/api/api_consumer.dart';
import 'core/api/dio_consumer.dart';
import 'core/api/token_refresher.dart';
import 'core/helpers/secure_storage_helper.dart';
import 'core/localization/locale_cubit.dart';
import 'core/notifications/push_service.dart';
import 'core/realtime/socket_service.dart';
import 'core/routing/app_router.dart';
import 'core/theme/theme_cubit.dart';
import 'features/addresses/data/datasources/address_remote_data_source.dart';
import 'features/addresses/data/repositories/address_repository_impl.dart';
import 'features/addresses/domain/repositories/address_repository.dart';
import 'features/addresses/domain/usecases/add_address_usecase.dart';
import 'features/addresses/domain/usecases/delete_address_usecase.dart';
import 'features/addresses/domain/usecases/update_address_usecase.dart';
import 'features/addresses/presentation/cubit/address_form_cubit.dart';
import 'features/addresses/presentation/cubit/addresses_cubit.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/catalog/data/datasources/catalog_remote_data_source.dart';
import 'features/catalog/data/repositories/catalog_repository_impl.dart';
import 'features/catalog/domain/repositories/catalog_repository.dart';
import 'features/catalog/domain/usecases/get_categories_usecase.dart';
import 'features/catalog/domain/usecases/get_cities_usecase.dart';
import 'features/catalog/domain/usecases/get_districts_usecase.dart';
import 'features/chat/data/datasources/chat_remote_data_source.dart';
import 'features/chat/data/repositories/chat_repository_impl.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/domain/usecases/get_messages_usecase.dart';
import 'features/chat/domain/usecases/send_message_usecase.dart';
import 'features/chat/presentation/cubit/chat_cubit.dart';
import 'features/jobs/data/datasources/job_remote_data_source.dart';
import 'features/jobs/data/repositories/job_repository_impl.dart';
import 'features/jobs/domain/repositories/job_repository.dart';
import 'features/jobs/domain/usecases/cancel_job_usecase.dart';
import 'features/jobs/domain/usecases/create_job_usecase.dart';
import 'features/jobs/domain/usecases/get_job_usecase.dart';
import 'features/jobs/domain/usecases/get_my_jobs_usecase.dart';
import 'features/jobs/domain/usecases/review_job_usecase.dart';
import 'features/jobs/domain/usecases/update_job_usecase.dart';
import 'features/jobs/domain/usecases/upload_job_photo_usecase.dart';
import 'features/jobs/presentation/cubit/create_job_cubit.dart';
import 'features/jobs/presentation/cubit/edit_job_cubit.dart';
import 'features/jobs/presentation/cubit/home_cubit.dart';
import 'features/jobs/presentation/cubit/job_detail_cubit.dart';
import 'features/profile/data/datasources/profile_remote_data_source.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_me_usecase.dart';
import 'features/profile/domain/usecases/update_name_usecase.dart';
import 'features/profile/presentation/cubit/profile_cubit.dart';
import 'features/splash/data/datasources/splash_session_data_source.dart';
import 'features/splash/data/repositories/splash_repository_impl.dart';
import 'features/splash/domain/repositories/splash_repository.dart';
import 'features/splash/domain/usecases/get_initial_destination.dart';
import 'features/splash/presentation/cubit/splash_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Core
  getIt.registerLazySingleton<SecureStorageHelper>(() => SecureStorageHelper());
  getIt.registerLazySingleton<TokenRefresher>(
    () => TokenRefresher(getIt<SecureStorageHelper>()),
  );
  getIt.registerLazySingleton<ApiConsumer>(
    () => DioConsumer(getIt<SecureStorageHelper>(), getIt<TokenRefresher>()),
  );
  getIt.registerLazySingleton<AppRouter>(() => AppRouter());
  getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
  getIt.registerLazySingleton<LocaleCubit>(() => LocaleCubit());
  getIt.registerLazySingleton<SocketService>(
    () => SocketService(getIt<TokenRefresher>()),
  );
  getIt.registerLazySingleton<PushService>(
    () => PushService(getIt<ApiConsumer>()),
  );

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

  // Auth
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
      getIt<SecureStorageHelper>(),
    ),
  );
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<RegisterUseCase>(
    () => RegisterUseCase(getIt<AuthRepository>()),
  );
  getIt.registerLazySingleton<LogoutUseCase>(
    () => LogoutUseCase(getIt<AuthRepository>()),
  );
  getIt.registerFactory<AuthCubit>(
    () => AuthCubit(getIt<LoginUseCase>(), getIt<RegisterUseCase>()),
  );

  // Catalog
  getIt.registerLazySingleton<CatalogRemoteDataSource>(
    () => CatalogRemoteDataSource(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<CatalogRepository>(
    () => CatalogRepositoryImpl(getIt<CatalogRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetCitiesUseCase>(
    () => GetCitiesUseCase(getIt<CatalogRepository>()),
  );
  getIt.registerLazySingleton<GetDistrictsUseCase>(
    () => GetDistrictsUseCase(getIt<CatalogRepository>()),
  );
  getIt.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(getIt<CatalogRepository>()),
  );

  // Addresses
  getIt.registerLazySingleton<AddressRemoteDataSource>(
    () => AddressRemoteDataSource(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<AddressRepository>(
    () => AddressRepositoryImpl(getIt<AddressRemoteDataSource>()),
  );
  getIt.registerLazySingleton<AddAddressUseCase>(
    () => AddAddressUseCase(getIt<AddressRepository>()),
  );
  getIt.registerLazySingleton<UpdateAddressUseCase>(
    () => UpdateAddressUseCase(getIt<AddressRepository>()),
  );
  getIt.registerLazySingleton<DeleteAddressUseCase>(
    () => DeleteAddressUseCase(getIt<AddressRepository>()),
  );
  getIt.registerFactory<AddressesCubit>(
    () => AddressesCubit(getIt<GetMeUseCase>(), getIt<DeleteAddressUseCase>()),
  );
  getIt.registerFactory<AddressFormCubit>(
    () => AddressFormCubit(
      getIt<GetCitiesUseCase>(),
      getIt<GetDistrictsUseCase>(),
      getIt<AddAddressUseCase>(),
      getIt<UpdateAddressUseCase>(),
    ),
  );

  // Jobs
  getIt.registerLazySingleton<JobRemoteDataSource>(
    () => JobRemoteDataSource(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<JobRepository>(
    () => JobRepositoryImpl(getIt<JobRemoteDataSource>()),
  );
  getIt.registerLazySingleton<CreateJobUseCase>(
    () => CreateJobUseCase(getIt<JobRepository>()),
  );
  getIt.registerLazySingleton<UploadJobPhotoUseCase>(
    () => UploadJobPhotoUseCase(getIt<JobRepository>()),
  );
  getIt.registerFactory<CreateJobCubit>(
    () => CreateJobCubit(
      getIt<GetCategoriesUseCase>(),
      getIt<GetCitiesUseCase>(),
      getIt<GetDistrictsUseCase>(),
      getIt<GetMeUseCase>(),
      getIt<CreateJobUseCase>(),
      getIt<UploadJobPhotoUseCase>(),
    ),
  );
  getIt.registerLazySingleton<GetMyJobsUseCase>(
    () => GetMyJobsUseCase(getIt<JobRepository>()),
  );
  getIt.registerLazySingleton<GetJobUseCase>(
    () => GetJobUseCase(getIt<JobRepository>()),
  );
  getIt.registerLazySingleton<UpdateJobUseCase>(
    () => UpdateJobUseCase(getIt<JobRepository>()),
  );
  getIt.registerLazySingleton<CancelJobUseCase>(
    () => CancelJobUseCase(getIt<JobRepository>()),
  );
  getIt.registerLazySingleton<ReviewJobUseCase>(
    () => ReviewJobUseCase(getIt<JobRepository>()),
  );
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(
      getIt<GetMyJobsUseCase>(),
      getIt<SocketService>(),
    ),
  );
  getIt.registerFactory<JobDetailCubit>(
    () => JobDetailCubit(
      getIt<GetJobUseCase>(),
      getIt<CancelJobUseCase>(),
      getIt<ReviewJobUseCase>(),
      getIt<SocketService>(),
    ),
  );
  getIt.registerFactory<EditJobCubit>(
    () => EditJobCubit(
      getIt<GetCategoriesUseCase>(),
      getIt<GetCitiesUseCase>(),
      getIt<GetDistrictsUseCase>(),
      getIt<UpdateJobUseCase>(),
    ),
  );

  // Chat
  getIt.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSource(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(getIt<ChatRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetMessagesUseCase>(
    () => GetMessagesUseCase(getIt<ChatRepository>()),
  );
  getIt.registerLazySingleton<SendMessageUseCase>(
    () => SendMessageUseCase(getIt<ChatRepository>()),
  );
  getIt.registerFactory<ChatCubit>(
    () => ChatCubit(
      getIt<GetMessagesUseCase>(),
      getIt<SendMessageUseCase>(),
      getIt<GetJobUseCase>(),
      getIt<SocketService>(),
    ),
  );

  // Profile
  getIt.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(getIt<ApiConsumer>()),
  );
  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(getIt<ProfileRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetMeUseCase>(
    () => GetMeUseCase(getIt<ProfileRepository>()),
  );
  getIt.registerLazySingleton<UpdateNameUseCase>(
    () => UpdateNameUseCase(getIt<ProfileRepository>()),
  );
  getIt.registerFactory<ProfileCubit>(
    () => ProfileCubit(getIt<GetMeUseCase>(), getIt<UpdateNameUseCase>()),
  );
}
