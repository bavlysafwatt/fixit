import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../addresses/domain/entities/address.dart';
import '../../../catalog/domain/entities/category.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../domain/entities/job.dart';

enum CreateJobStatus { initial, loading, ready, submitting, created, failure }

class CreateJobState extends Equatable {
  const CreateJobState({
    this.status = CreateJobStatus.initial,
    this.categories = const [],
    this.cities = const [],
    this.districts = const [],
    this.selectedCity,
    this.selectedDistrict,
    this.savedAddresses = const [],
    this.createdJob,
    this.failedPhotoCount = 0,
    this.error,
  });

  final CreateJobStatus status;
  final List<Category> categories;
  final List<City> cities;
  final List<District> districts;
  final City? selectedCity;
  final District? selectedDistrict;
  final List<Address> savedAddresses;
  final Job? createdJob;
  final int failedPhotoCount;
  final GenericException? error;

  @override
  List<Object?> get props => [
        status,
        categories,
        cities,
        districts,
        selectedCity,
        selectedDistrict,
        savedAddresses,
        createdJob,
        failedPhotoCount,
        error,
      ];
}
