import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job_message.dart';
import '../repositories/chat_repository.dart';

class SendMessageUseCase extends UseCase<JobMessage, SendMessageParams> {
  SendMessageUseCase(this._chatRepository);

  final ChatRepository _chatRepository;

  @override
  Future<Either<GenericException, JobMessage>> call(SendMessageParams params) {
    return _chatRepository.sendMessage(
      params.jobId,
      text: params.text,
      clientMessageId: params.clientMessageId,
    );
  }
}

class SendMessageParams extends Equatable {
  const SendMessageParams({
    required this.jobId,
    required this.text,
    required this.clientMessageId,
  });

  final String jobId;
  final String text;
  final String clientMessageId;

  @override
  List<Object?> get props => [jobId, text, clientMessageId];
}
