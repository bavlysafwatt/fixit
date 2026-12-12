import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../../catalog/domain/usecases/get_categories_usecase.dart';
import '../../../catalog/domain/usecases/get_cities_usecase.dart';
import '../../../catalog/domain/usecases/get_districts_usecase.dart';
import '../../domain/entities/job.dart';
import '../../domain/usecases/update_job_usecase.dart';
import 'edit_job_state.dart';

class EditJobCubit extends Cubit<EditJobState> {
  EditJobCubit(
    this._getCategories,
    this._getCities,
    this._getDistricts,
    this._updateJob,
  ) : super(const EditJobState());

  final GetCategoriesUseCase _getCategories;
  final GetCitiesUseCase _getCities;
  final GetDistrictsUseCase _getDistricts;
  final UpdateJobUseCase _updateJob;

  Future<void> init(Job job) async {
    emit(EditJobState(status: EditJobStatus.loading, job: job));

    final categoriesResult = await _getCategories(const NoParams());
    final categories = categoriesResult.fold(
      (exception) {
        emit(EditJobState(status: EditJobStatus.failure, job: job, error: exception));
        return null;
      },
      (categories) => categories,
    );
    if (categories == null) {
      return;
    }

    final citiesResult = await _getCities(const NoParams());
    final cities = citiesResult.fold(
      (exception) {
        emit(EditJobState(
          status: EditJobStatus.failure,
          job: job,
          categories: categories,
          error: exception,
        ));
        return null;
      },
      (cities) => cities,
    );
    if (cities == null) {
      return;
    }

    // Preselect the job's city so its districts load for the district picker.
    City? selectedCity;
    for (final city in cities) {
      if (city.id == job.cityId) {
        selectedCity = city;
      }
    }

    List<District> districts = [];
    if (selectedCity != null) {
      final districtsResult = await _getDistricts(selectedCity.id);
      districts = districtsResult.fold<List<District>>(
        (_) => [],
        (districts) => districts,
      );
    }

    emit(
      EditJobState(
        status: EditJobStatus.ready,
        job: job,
        categories: categories,
        cities: cities,
        selectedCity: selectedCity,
        districts: districts,
      ),
    );
  }

  Future<void> selectCity(City city) async {
    emit(
      state.copyWith(
        status: EditJobStatus.ready,
        selectedCity: city,
        districts: const [],
        error: null,
      ),
    );

    final districtsResult = await _getDistricts(city.id);

    districtsResult.fold(
      (exception) => emit(state.copyWith(status: EditJobStatus.failure, error: exception)),
      (districts) => emit(state.copyWith(districts: districts)),
    );
  }

  Future<void> save({
    required String categoryId,
    required String description,
    DateTime? preferredTime,
    String? districtId,
    String? addressDetails,
  }) async {
    final job = state.job;
    if (job == null) {
      return;
    }

    emit(state.copyWith(status: EditJobStatus.saving, error: null));

    final result = await _updateJob(
      UpdateJobParams(
        jobId: job.id,
        categoryId: categoryId,
        description: description,
        preferredTime: preferredTime,
        districtId: districtId,
        addressDetails: addressDetails,
      ),
    );

    result.fold(
      (exception) => emit(state.copyWith(status: EditJobStatus.failure, error: exception)),
      (updated) => emit(state.copyWith(status: EditJobStatus.saved, job: updated)),
    );
  }
}
