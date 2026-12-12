import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job.dart';
import '../repositories/job_repository.dart';

class UpdateJobUseCase extends UseCase<Job, UpdateJobParams> {
  UpdateJobUseCase(this._jobRepository);

  final JobRepository _jobRepository;

  @override
  Future<Either<GenericException, Job>> call(UpdateJobParams params) {
    return _jobRepository.updateJob(
      params.jobId,
      categoryId: params.categoryId,
      description: params.description,
      districtId: params.districtId,
      addressDetails: params.addressDetails,
      preferredTime: params.preferredTime,
    );
  }
}

class UpdateJobParams extends Equatable {
  const UpdateJobParams({
    required this.jobId,
    this.categoryId,
    this.description,
    this.districtId,
    this.addressDetails,
    this.preferredTime,
  });

  final String jobId;
  final String? categoryId;
  final String? description;
  final String? districtId;
  final String? addressDetails;
  final DateTime? preferredTime;

  @override
  List<Object?> get props => [
        jobId,
        categoryId,
        description,
        districtId,
        addressDetails,
        preferredTime,
      ];
}
