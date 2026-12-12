import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/job.dart';

enum JobDetailStatus {
  initial,
  loading,
  loaded,
  failure,
  cancelling,
  cancelled,
  reviewing,
  reviewed,
}

class JobDetailState extends Equatable {
  const JobDetailState({this.status = JobDetailStatus.initial, this.job, this.error});

  final JobDetailStatus status;
  final Job? job;
  final GenericException? error;

  @override
  List<Object?> get props => [status, job, error];
}
