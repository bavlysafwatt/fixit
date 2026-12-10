import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/job.dart';
import '../../domain/repositories/job_repository.dart';
import '../datasources/job_remote_data_source.dart';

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
  }) async {
    try {
      final job = await _remoteDataSource.createJob(
        categoryId: categoryId,
        description: description,
        districtId: districtId,
        addressDetails: addressDetails,
        preferredTime: preferredTime,
        clientRequestId: clientRequestId,
      );
      return Right(job.toEntity());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, Job>> uploadPhoto({
    required String jobId,
    required String filePath,
  }) async {
    try {
      final job = await _remoteDataSource.uploadPhoto(jobId, filePath);
      return Right(job.toEntity());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
