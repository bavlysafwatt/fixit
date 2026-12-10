import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/job_model.dart';

class JobRemoteDataSource {
  JobRemoteDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  Future<JobModel> createJob({
    required String categoryId,
    required String description,
    required String districtId,
    required String addressDetails,
    DateTime? preferredTime,
    required String clientRequestId,
  }) async {
    final response = await _apiConsumer.post(
      EndPoints.jobs,
      body: {
        'categoryId': categoryId,
        'description': description,
        'address': {'districtId': districtId, 'details': addressDetails},
        if (preferredTime != null) 'preferredTime': preferredTime.toIso8601String(),
        'clientRequestId': clientRequestId,
      },
    );

    return JobModel.fromJson(response['data']['job'] as Map<String, dynamic>);
  }

  Future<JobModel> uploadPhoto(String jobId, String filePath) async {
    final response = await _apiConsumer.uploadFile(
      EndPoints.jobPhotos(jobId),
      filePath,
    );

    return JobModel.fromJson(response['data']['job'] as Map<String, dynamic>);
  }
}
