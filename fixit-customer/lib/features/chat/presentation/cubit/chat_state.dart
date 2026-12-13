import 'package:equatable/equatable.dart';

import '../../../../core/error/exceptions.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../domain/entities/job_message.dart';

enum ChatStatus { initial, loading, loaded, failure }

class ChatState extends Equatable {
  const ChatState({
    this.status = ChatStatus.initial,
    this.job,
    this.messages = const [],
    this.hasMore = false,
    this.isLoadingMore = false,
    this.isSending = false,
    this.error,
  });

  final ChatStatus status;
  final Job? job;

  /// Newest first.
  final List<JobMessage> messages;
  final bool hasMore;
  final bool isLoadingMore;
  final bool isSending;
  final GenericException? error;

  bool get isWritable => job?.canChat ?? false;

  ChatState copyWith({
    ChatStatus? status,
    Job? job,
    List<JobMessage>? messages,
    bool? hasMore,
    bool? isLoadingMore,
    bool? isSending,
    GenericException? error,
  }) {
    return ChatState(
      status: status ?? this.status,
      job: job ?? this.job,
      messages: messages ?? this.messages,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      isSending: isSending ?? this.isSending,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, job, messages, hasMore, isLoadingMore, isSending, error];
}
