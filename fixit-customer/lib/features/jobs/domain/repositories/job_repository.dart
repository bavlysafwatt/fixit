import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../entities/job.dart';

abstract interface class JobRepository {
  Future<Either<GenericException, Job>> createJob({
    required String categoryId,
    required String description,
    required String districtId,
    required String addressDetails,
    DateTime? preferredTime,
    required String clientRequestId,
  });

  Future<Either<GenericException, Job>> uploadPhoto({
    required String jobId,
    required String filePath,
  });

  Future<Either<GenericException, ({List<Job> jobs, bool hasMore})>> getMyJobs({
    int page,
    int limit,
    String? status,
  });

  Future<Either<GenericException, Job>> getJobById(String jobId);

  Future<Either<GenericException, Job>> updateJob(
    String jobId, {
    String? categoryId,
    String? description,
    String? districtId,
    String? addressDetails,
    DateTime? preferredTime,
  });

  Future<Either<GenericException, Job>> cancelJob(String jobId);

  Future<Either<GenericException, Job>> reviewJob(
    String jobId, {
    required int rating,
    String? comment,
  });
}
