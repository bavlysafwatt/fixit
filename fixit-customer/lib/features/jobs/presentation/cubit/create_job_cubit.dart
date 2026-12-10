import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/uuid_helper.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../catalog/domain/entities/category.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../../catalog/domain/usecases/get_categories_usecase.dart';
import '../../../catalog/domain/usecases/get_cities_usecase.dart';
import '../../../catalog/domain/usecases/get_districts_usecase.dart';
import '../../../profile/domain/usecases/get_me_usecase.dart';
import '../../domain/entities/job.dart';
import '../../domain/usecases/create_job_usecase.dart';
import '../../domain/usecases/upload_job_photo_usecase.dart';
import 'create_job_state.dart';

class CreateJobCubit extends Cubit<CreateJobState> {
  CreateJobCubit(
    this._getCategories,
    this._getCities,
    this._getDistricts,
    this._getMe,
    this._createJob,
    this._uploadJobPhoto,
  ) : super(const CreateJobState());

  final GetCategoriesUseCase _getCategories;
  final GetCitiesUseCase _getCities;
  final GetDistrictsUseCase _getDistricts;
  final GetMeUseCase _getMe;
  final CreateJobUseCase _createJob;
  final UploadJobPhotoUseCase _uploadJobPhoto;

  /// Kept across retries so a retried submit cannot create a duplicate job.
  String? _pendingClientRequestId;

  Future<void> init() async {
    emit(const CreateJobState(status: CreateJobStatus.loading));

    final categoriesResult = await _getCategories(const NoParams());
    final categories = categoriesResult.fold<List<Category>?>(
      (exception) {
        emit(CreateJobState(status: CreateJobStatus.failure, error: exception));
        return null;
      },
      (categories) => categories,
    );
    if (categories == null) {
      return;
    }

    final citiesResult = await _getCities(const NoParams());
    final cities = citiesResult.fold<List<City>?>(
      (exception) {
        emit(CreateJobState(status: CreateJobStatus.failure, error: exception));
        return null;
      },
      (cities) => cities,
    );
    if (cities == null) {
      return;
    }

    final meResult = await _getMe(const NoParams());
    final savedAddresses = meResult.fold<List<Address>>(
      (_) => [],
      (profile) => profile.addresses,
    );

    emit(
      CreateJobState(
        status: CreateJobStatus.ready,
        categories: categories,
        cities: cities,
        savedAddresses: savedAddresses,
      ),
    );
  }

  Future<void> selectCity(City city) async {
    emit(_copyWith(selectedCity: city, districts: const [], clearSelection: true));

    final districtsResult = await _getDistricts(city.id);

    districtsResult.fold(
      (exception) => emit(_copyWith(status: CreateJobStatus.failure, error: exception)),
      (districts) => emit(_copyWith(districts: districts)),
    );
  }

  void selectDistrict(District district) {
    emit(_copyWith(selectedDistrict: district));
  }

  Future<void> selectSavedAddress(Address address) async {
    City? city;
    for (final candidate in state.cities) {
      if (candidate.id == address.cityId) {
        city = candidate;
      }
    }

    if (city == null) {
      return;
    }

    await selectCity(city);

    District? district;
    for (final candidate in state.districts) {
      if (candidate.id == address.districtId) {
        district = candidate;
      }
    }

    if (district != null) {
      selectDistrict(district);
    }
  }

  Future<void> submit({
    required String categoryId,
    required String districtId,
    required String addressDetails,
    required String description,
    DateTime? preferredTime,
    required List<String> photoPaths,
  }) async {
    _pendingClientRequestId ??= generateUuid();

    emit(_copyWith(status: CreateJobStatus.submitting));

    final createResult = await _createJob(
      CreateJobParams(
        categoryId: categoryId,
        description: description,
        districtId: districtId,
        addressDetails: addressDetails,
        preferredTime: preferredTime,
        clientRequestId: _pendingClientRequestId!,
      ),
    );

    Job? createdJob;

    createResult.fold(
      (exception) => emit(_copyWith(status: CreateJobStatus.failure, error: exception)),
      (job) => createdJob = job,
    );

    final job = createdJob;
    if (job == null) {
      return;
    }

    var failedPhotoCount = 0;

    for (final path in photoPaths) {
      final uploadResult = await _uploadJobPhoto(
        UploadJobPhotoParams(jobId: job.id, filePath: path),
      );
      uploadResult.fold((_) => failedPhotoCount++, (_) {});
    }

    _pendingClientRequestId = null;

    emit(
      _copyWith(
        status: CreateJobStatus.created,
        createdJob: job,
        failedPhotoCount: failedPhotoCount,
      ),
    );
  }

  CreateJobState _copyWith({
    CreateJobStatus? status,
    List<District>? districts,
    City? selectedCity,
    District? selectedDistrict,
    bool clearSelection = false,
    Job? createdJob,
    int? failedPhotoCount,
    GenericException? error,
  }) {
    return CreateJobState(
      status: status ?? state.status,
      categories: state.categories,
      cities: state.cities,
      districts: districts ?? state.districts,
      selectedCity: clearSelection ? selectedCity : (selectedCity ?? state.selectedCity),
      selectedDistrict: clearSelection ? null : (selectedDistrict ?? state.selectedDistrict),
      savedAddresses: state.savedAddresses,
      createdJob: createdJob ?? state.createdJob,
      failedPhotoCount: failedPhotoCount ?? state.failedPhotoCount,
      error: error,
    );
  }
}
