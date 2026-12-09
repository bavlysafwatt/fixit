import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';

enum AddressFormStatus { initial, loading, ready, saving, saved, failure }

class AddressFormState extends Equatable {
  const AddressFormState({
    this.status = AddressFormStatus.initial,
    this.cities = const [],
    this.districts = const [],
    this.selectedCity,
    this.error,
  });

  final AddressFormStatus status;
  final List<City> cities;
  final List<District> districts;
  final City? selectedCity;
  final GenericException? error;

  @override
  List<Object?> get props => [status, cities, districts, selectedCity, error];
}
