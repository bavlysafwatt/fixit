import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job.dart';
import '../repositories/job_repository.dart';

class GetMyJobsUseCase
    extends UseCase<({List<Job> jobs, bool hasMore}), GetMyJobsParams> {
  GetMyJobsUseCase(this._jobRepository);

  final JobRepository _jobRepository;

  @override
  Future<Either<GenericException, ({List<Job> jobs, bool hasMore})>> call(
    GetMyJobsParams params,
  ) {
    return _jobRepository.getMyJobs(
      page: params.page,
      limit: params.limit,
      status: params.status,
    );
  }
}

class GetMyJobsParams extends Equatable {
  const GetMyJobsParams({this.page = 1, this.limit = 20, this.status});

  final int page;
  final int limit;
  final String? status;

  @override
  List<Object?> get props => [page, limit, status];
}
