import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job.dart';
import '../repositories/job_repository.dart';

class ReviewJobUseCase extends UseCase<Job, ReviewJobParams> {
  ReviewJobUseCase(this._jobRepository);

  final JobRepository _jobRepository;

  @override
  Future<Either<GenericException, Job>> call(ReviewJobParams params) {
    return _jobRepository.reviewJob(
      params.jobId,
      rating: params.rating,
      comment: params.comment,
    );
  }
}

class ReviewJobParams extends Equatable {
  const ReviewJobParams({required this.jobId, required this.rating, this.comment});

  final String jobId;
  final int rating;
  final String? comment;

  @override
  List<Object?> get props => [jobId, rating, comment];
}
