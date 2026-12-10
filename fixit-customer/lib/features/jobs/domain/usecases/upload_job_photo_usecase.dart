import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job.dart';
import '../repositories/job_repository.dart';

class UploadJobPhotoUseCase extends UseCase<Job, UploadJobPhotoParams> {
  UploadJobPhotoUseCase(this._jobRepository);

  final JobRepository _jobRepository;

  @override
  Future<Either<GenericException, Job>> call(UploadJobPhotoParams params) {
    return _jobRepository.uploadPhoto(jobId: params.jobId, filePath: params.filePath);
  }
}

class UploadJobPhotoParams extends Equatable {
  const UploadJobPhotoParams({required this.jobId, required this.filePath});

  final String jobId;
  final String filePath;

  @override
  List<Object?> get props => [jobId, filePath];
}
