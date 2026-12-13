import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../entities/job_message.dart';

abstract interface class ChatRepository {
  Future<Either<GenericException, ({List<JobMessage> messages, bool hasMore})>>
      getMessages(String jobId, {String? before, int limit});

  Future<Either<GenericException, JobMessage>> sendMessage(
    String jobId, {
    required String text,
    required String clientMessageId,
  });
}
