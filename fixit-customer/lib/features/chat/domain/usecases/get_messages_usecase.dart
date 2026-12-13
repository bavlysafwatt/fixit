import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/job_message.dart';
import '../repositories/chat_repository.dart';

class GetMessagesUseCase
    extends UseCase<({List<JobMessage> messages, bool hasMore}), GetMessagesParams> {
  GetMessagesUseCase(this._chatRepository);

  final ChatRepository _chatRepository;

  @override
  Future<Either<GenericException, ({List<JobMessage> messages, bool hasMore})>> call(
    GetMessagesParams params,
  ) {
    return _chatRepository.getMessages(
      params.jobId,
      before: params.before,
      limit: params.limit,
    );
  }
}

class GetMessagesParams extends Equatable {
  const GetMessagesParams({required this.jobId, this.before, this.limit = 30});

  final String jobId;
  final String? before;
  final int limit;

  @override
  List<Object?> get props => [jobId, before, limit];
}
