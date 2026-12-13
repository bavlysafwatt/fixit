import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../domain/entities/job_message.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_data_source.dart';

class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl(this._remoteDataSource);

  final ChatRemoteDataSource _remoteDataSource;

  @override
  Future<Either<GenericException, ({List<JobMessage> messages, bool hasMore})>>
      getMessages(String jobId, {String? before, int limit = 30}) async {
    try {
      final result = await _remoteDataSource.getMessages(
        jobId,
        before: before,
        limit: limit,
      );

      return Right((
        messages: result.messages.map((message) => message.toEntity()).toList(),
        hasMore: result.hasMore,
      ));
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }

  @override
  Future<Either<GenericException, JobMessage>> sendMessage(
    String jobId, {
    required String text,
    required String clientMessageId,
  }) async {
    try {
      final message = await _remoteDataSource.sendMessage(
        jobId,
        text: text,
        clientMessageId: clientMessageId,
      );
      return Right(message.toEntity());
    } on GenericException catch (exception) {
      return Left(exception);
    } catch (error) {
      return Left(GenericException(message: error.toString()));
    }
  }
}
