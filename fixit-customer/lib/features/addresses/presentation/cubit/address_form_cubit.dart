import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../../catalog/domain/usecases/get_cities_usecase.dart';
import '../../../catalog/domain/usecases/get_districts_usecase.dart';
import '../../domain/entities/address.dart';
import '../../domain/usecases/add_address_usecase.dart';
import '../../domain/usecases/update_address_usecase.dart';
import 'address_form_state.dart';

class AddressFormCubit extends Cubit<AddressFormState> {
  AddressFormCubit(
    this._getCities,
    this._getDistricts,
    this._addAddress,
    this._updateAddress,
  ) : super(const AddressFormState());

  final GetCitiesUseCase _getCities;
  final GetDistrictsUseCase _getDistricts;
  final AddAddressUseCase _addAddress;
  final UpdateAddressUseCase _updateAddress;

  Future<void> init({Address? address}) async {
    emit(const AddressFormState(status: AddressFormStatus.loading));

    final citiesResult = await _getCities(const NoParams());
    final cities = citiesResult.fold<List<City>?>((exception) {
      emit(
        AddressFormState(status: AddressFormStatus.failure, error: exception),
      );
      return null;
    }, (cities) => cities);

    if (cities == null) {
      return;
    }

    City? selectedCity;
    List<District> districts = [];

    if (address != null) {
      // The address already carries its city id from the backend.
      for (final city in cities) {
        if (city.id == address.cityId) {
          selectedCity = city;
        }
      }

      if (selectedCity != null) {
        final districtsResult = await _getDistricts(selectedCity.id);
        districts = districtsResult.fold<List<District>>(
          (_) => [],
          (districts) => districts,
        );
      }
    }

    emit(
      AddressFormState(
        status: AddressFormStatus.ready,
        cities: cities,
        districts: districts,
        selectedCity: selectedCity,
      ),
    );
  }

  Future<void> selectCity(City city) async {
    emit(
      AddressFormState(
        status: AddressFormStatus.ready,
        cities: state.cities,
        selectedCity: city,
      ),
    );

    final districtsResult = await _getDistricts(city.id);

    districtsResult.fold(
      (exception) => emit(
        AddressFormState(
          status: AddressFormStatus.failure,
          cities: state.cities,
          selectedCity: city,
          error: exception,
        ),
      ),
      (districts) => emit(
        AddressFormState(
          status: AddressFormStatus.ready,
          cities: state.cities,
          districts: districts,
          selectedCity: city,
        ),
      ),
    );
  }

  Future<void> submit({
    required String label,
    required String districtId,
    required String details,
    Address? editing,
  }) async {
    emit(
      AddressFormState(
        status: AddressFormStatus.saving,
        cities: state.cities,
        districts: state.districts,
        selectedCity: state.selectedCity,
      ),
    );

    final Either<GenericException, List<Address>> result;

    if (editing == null) {
      result = await _addAddress(
        AddressParams(label: label, districtId: districtId, details: details),
      );
    } else {
      result = await _updateAddress(
        UpdateAddressParams(
          addressId: editing.id,
          label: label,
          districtId: districtId,
          details: details,
        ),
      );
    }

    result.fold(
      (exception) => emit(
        AddressFormState(
          status: AddressFormStatus.failure,
          cities: state.cities,
          districts: state.districts,
          selectedCity: state.selectedCity,
          error: exception,
        ),
      ),
      (_) => emit(
        AddressFormState(
          status: AddressFormStatus.saved,
          cities: state.cities,
          districts: state.districts,
          selectedCity: state.selectedCity,
        ),
      ),
    );
  }
}
