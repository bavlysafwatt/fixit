import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/job.dart';
import '../../domain/repositories/job_repository.dart';
import '../datasources/job_remote_data_source.dart';
import '../models/job_model.dart';

class JobRepositoryImpl implements JobRepository {
  JobRepositoryImpl(this._remoteDataSource);

  final JobRemoteDataSource _remoteDataSource;

  @override
  Future<Either<GenericException, Job>> createJob({
    required String categoryId,
    required String description,
    required String districtId,
    required String addressDetails,
    DateTime? preferredTime,
    required String clientRequestId,
  }) {
    return _guard(
      () => _remoteDataSource.createJob(
        categoryId: categoryId,
        description: description,
        districtId: districtId,
        addressDetails: addressDetails,
        preferredTime: preferredTime,
        clientRequestId: clientRequestId,
      ),
    );
  }

  @override
  Future<Either<GenericException, Job>> uploadPhoto({
    required String jobId,
    required String filePath,
  }) {
    return _guard(() => _remoteDataSource.uploadPhoto(jobId, filePath));
  }

  @override
  Future<Either<GenericException, ({List<Job> jobs, bool hasMore})>> getMyJobs({
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    try {
      final result = await _remoteDataSource.getMyJobs(
        page: page,
        limit: limit,
        status: status,
      );

      return Right((
        jobs: result.jobs.map((job) => job.toEntity()).toList(),
        hasMore: result.hasMore,
      ));
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, Job>> getJobById(String jobId) {
    return _guard(() => _remoteDataSource.getJobById(jobId));
  }

  @override
  Future<Either<GenericException, Job>> updateJob(
    String jobId, {
    String? categoryId,
    String? description,
    String? districtId,
    String? addressDetails,
    DateTime? preferredTime,
  }) {
    return _guard(
      () => _remoteDataSource.updateJob(
        jobId,
        categoryId: categoryId,
        description: description,
        districtId: districtId,
        addressDetails: addressDetails,
        preferredTime: preferredTime,
      ),
    );
  }

  @override
  Future<Either<GenericException, Job>> cancelJob(String jobId) {
    return _guard(() => _remoteDataSource.cancelJob(jobId));
  }

  @override
  Future<Either<GenericException, Job>> reviewJob(
    String jobId, {
    required int rating,
    String? comment,
  }) {
    return _guard(
      () => _remoteDataSource.reviewJob(jobId, rating: rating, comment: comment),
    );
  }

  Future<Either<GenericException, Job>> _guard(
    Future<JobModel> Function() action,
  ) async {
    try {
      final job = await action();
      return Right(job.toEntity());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
