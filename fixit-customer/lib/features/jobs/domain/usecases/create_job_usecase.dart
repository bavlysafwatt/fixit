import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job.dart';
import '../repositories/job_repository.dart';

class CreateJobUseCase extends UseCase<Job, CreateJobParams> {
  CreateJobUseCase(this._jobRepository);

  final JobRepository _jobRepository;

  @override
  Future<Either<GenericException, Job>> call(CreateJobParams params) {
    return _jobRepository.createJob(
      categoryId: params.categoryId,
      description: params.description,
      districtId: params.districtId,
      addressDetails: params.addressDetails,
      preferredTime: params.preferredTime,
      clientRequestId: params.clientRequestId,
    );
  }
}

class CreateJobParams extends Equatable {
  const CreateJobParams({
    required this.categoryId,
    required this.description,
    required this.districtId,
    required this.addressDetails,
    required this.preferredTime,
    required this.clientRequestId,
  });

  final String categoryId;
  final String description;
  final String districtId;
  final String addressDetails;
  final DateTime? preferredTime;
  final String clientRequestId;

  @override
  List<Object?> get props => [
        categoryId,
        description,
        districtId,
        addressDetails,
        preferredTime,
        clientRequestId,
      ];
}
