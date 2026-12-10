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
}
