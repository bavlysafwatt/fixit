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

  Future<({List<JobModel> jobs, bool hasMore})> getMyJobs({
    int page = 1,
    int limit = 20,
    String? status,
  }) async {
    final response = await _apiConsumer.get(
      EndPoints.jobsMine,
      queryParameters: {
        'page': page,
        'limit': limit,
        'status': ?status,
      },
    );

    final jobs = response['data'] as List<dynamic>;
    final hasMore = response['hasMore'] as bool? ?? false;

    return (
      jobs: jobs.map((job) => JobModel.fromJson(job as Map<String, dynamic>)).toList(),
      hasMore: hasMore,
    );
  }

  Future<JobModel> getJobById(String jobId) async {
    final response = await _apiConsumer.get(EndPoints.job(jobId));
    return JobModel.fromJson(response['data']['job'] as Map<String, dynamic>);
  }

  Future<JobModel> updateJob(
    String jobId, {
    String? categoryId,
    String? description,
    String? districtId,
    String? addressDetails,
    DateTime? preferredTime,
  }) async {
    final response = await _apiConsumer.patch(
      EndPoints.job(jobId),
      body: {
        'categoryId': ?categoryId,
        'description': ?description,
        if (districtId != null && addressDetails != null)
          'address': {'districtId': districtId, 'details': addressDetails},
        if (preferredTime != null) 'preferredTime': preferredTime.toIso8601String(),
      },
    );

    return JobModel.fromJson(response['data']['job'] as Map<String, dynamic>);
  }

  Future<JobModel> cancelJob(String jobId) async {
    final response = await _apiConsumer.post(EndPoints.jobCancel(jobId));
    return JobModel.fromJson(response['data']['job'] as Map<String, dynamic>);
  }

  Future<JobModel> reviewJob(
    String jobId, {
    required int rating,
    String? comment,
  }) async {
    final response = await _apiConsumer.post(
      EndPoints.jobReview(jobId),
      body: {
        'rating': rating,
        if (comment != null && comment.isNotEmpty) 'comment': comment,
      },
    );

    return JobModel.fromJson(response['data']['job'] as Map<String, dynamic>);
  }
}
