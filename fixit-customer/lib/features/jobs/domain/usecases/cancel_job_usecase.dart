import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job.dart';
import '../repositories/job_repository.dart';

class CancelJobUseCase extends UseCase<Job, String> {
  CancelJobUseCase(this._jobRepository);

  final JobRepository _jobRepository;

  @override
  Future<Either<GenericException, Job>> call(String jobId) {
    return _jobRepository.cancelJob(jobId);
  }
}
