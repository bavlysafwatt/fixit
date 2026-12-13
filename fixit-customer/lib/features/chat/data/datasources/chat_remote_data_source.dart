import '../../../../core/api/api_consumer.dart';
import '../../../../core/api/end_points.dart';
import '../models/job_message_model.dart';

class ChatRemoteDataSource {
  ChatRemoteDataSource(this._apiConsumer);

  final ApiConsumer _apiConsumer;

  Future<({List<JobMessageModel> messages, bool hasMore})> getMessages(
    String jobId, {
    String? before,
    int limit = 30,
  }) async {
    final response = await _apiConsumer.get(
      EndPoints.jobMessages(jobId),
      queryParameters: {
        'limit': limit,
        'before': ?before,
      },
    );

    final messages = response['data'] as List<dynamic>;
    final hasMore = response['hasMore'] as bool? ?? false;

    return (
      messages: messages
          .map((message) => JobMessageModel.fromJson(message as Map<String, dynamic>))
          .toList(),
      hasMore: hasMore,
    );
  }

  Future<JobMessageModel> sendMessage(
    String jobId, {
    required String text,
    required String clientMessageId,
  }) async {
    final response = await _apiConsumer.post(
      EndPoints.jobMessages(jobId),
      body: {'text': text, 'clientMessageId': clientMessageId},
    );

    return JobMessageModel.fromJson(
      response['data']['message'] as Map<String, dynamic>,
    );
  }
}
