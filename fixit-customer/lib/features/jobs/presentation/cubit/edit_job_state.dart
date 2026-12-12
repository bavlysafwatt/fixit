import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../catalog/domain/entities/category.dart';
import '../../../catalog/domain/entities/city.dart';
import '../../../catalog/domain/entities/district.dart';
import '../../domain/entities/job.dart';

enum EditJobStatus { initial, loading, ready, saving, saved, failure }

class EditJobState extends Equatable {
  const EditJobState({
    this.status = EditJobStatus.initial,
    this.job,
    this.categories = const [],
    this.cities = const [],
    this.districts = const [],
    this.selectedCity,
    this.error,
  });

  final EditJobStatus status;
  final Job? job;
  final List<Category> categories;
  final List<City> cities;
  final List<District> districts;
  final City? selectedCity;
  final GenericException? error;

  EditJobState copyWith({
    EditJobStatus? status,
    Job? job,
    List<Category>? categories,
    List<City>? cities,
    List<District>? districts,
    City? selectedCity,
    GenericException? error,
  }) {
    return EditJobState(
      status: status ?? this.status,
      job: job ?? this.job,
      categories: categories ?? this.categories,
      cities: cities ?? this.cities,
      districts: districts ?? this.districts,
      selectedCity: selectedCity ?? this.selectedCity,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, job, categories, cities, districts, selectedCity, error];
}
