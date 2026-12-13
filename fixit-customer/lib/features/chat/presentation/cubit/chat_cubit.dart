import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/realtime/socket_job_update_event.dart';
import '../../../../core/realtime/socket_message_event.dart';
import '../../../../core/realtime/socket_service.dart';
import '../../../../core/utils/uuid_helper.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/usecases/get_job_usecase.dart';
import '../../domain/entities/job_message.dart';
import '../../domain/usecases/get_messages_usecase.dart';
import '../../domain/usecases/send_message_usecase.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit(
    this._getMessages,
    this._sendMessage,
    this._getJob,
    this._socketService,
  ) : super(const ChatState());

  final GetMessagesUseCase _getMessages;
  final SendMessageUseCase _sendMessage;
  final GetJobUseCase _getJob;
  final SocketService _socketService;

  StreamSubscription<SocketMessageEvent>? _messageSubscription;
  StreamSubscription<SocketJobUpdateEvent>? _jobUpdateSubscription;
  StreamSubscription<void>? _reconnectSubscription;

  Future<void> init(Job job) async {
    emit(ChatState(status: ChatStatus.loading, job: job));

    await _socketService.joinJob(job.id);

    _messageSubscription = _socketService.messageStream.listen(_onSocketMessage);
    _jobUpdateSubscription = _socketService.jobUpdateStream.listen(_onJobUpdate);
    _reconnectSubscription = _socketService.reconnectStream.listen((_) {
      _syncLatest();
    });

    await _loadFirstPage(job.id);
  }

  /// After a reconnect, fetch page 1 and merge so missed messages appear.
  Future<void> _syncLatest() async {
    final job = state.job;
    if (job == null) {
      return;
    }

    final result = await _getMessages(GetMessagesParams(jobId: job.id));

    result.fold((_) {}, (data) {
      emit(state.copyWith(messages: _mergeNewestFirst(state.messages, data.messages)));
    });
  }

  Future<void> _loadFirstPage(String jobId) async {
    final result = await _getMessages(GetMessagesParams(jobId: jobId));

    result.fold(
      (exception) => emit(
        ChatState(status: ChatStatus.failure, job: state.job, error: exception),
      ),
      (data) => emit(
        ChatState(
          status: ChatStatus.loaded,
          job: state.job,
          messages: data.messages,
          hasMore: data.hasMore,
        ),
      ),
    );
  }

  Future<void> loadMore() async {
    final job = state.job;
    if (job == null ||
        !state.hasMore ||
        state.isLoadingMore ||
        state.messages.isEmpty) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true));

    final result = await _getMessages(
      GetMessagesParams(jobId: job.id, before: state.messages.last.id),
    );

    result.fold(
      (exception) => emit(state.copyWith(isLoadingMore: false, error: exception)),
      (data) => emit(
        state.copyWith(
          isLoadingMore: false,
          messages: _mergeNewestFirst(state.messages, data.messages),
          hasMore: data.hasMore,
        ),
      ),
    );
  }

  Future<void> send(String text) async {
    final job = state.job;
    final trimmed = text.trim();

    if (job == null || trimmed.isEmpty || state.isSending) {
      return;
    }

    emit(state.copyWith(isSending: true));

    final result = await _sendMessage(
      SendMessageParams(
        jobId: job.id,
        text: trimmed,
        clientMessageId: generateUuid(),
      ),
    );

    result.fold(
      (exception) => emit(state.copyWith(isSending: false, error: exception)),
      (message) => emit(
        state.copyWith(
          isSending: false,
          messages: _mergeNewestFirst(state.messages, [message]),
        ),
      ),
    );
  }

  void _onSocketMessage(SocketMessageEvent event) {
    if (event.jobId != state.job?.id) {
      return;
    }

    final message = JobMessage(
      id: event.id,
      jobId: event.jobId,
      senderId: event.senderId,
      text: event.text,
      clientMessageId: event.clientMessageId,
      createdAt: event.createdAt,
    );

    emit(state.copyWith(messages: _mergeNewestFirst(state.messages, [message])));
  }

  Future<void> _onJobUpdate(SocketJobUpdateEvent event) async {
    if (event.jobId != state.job?.id) {
      return;
    }

    final result = await _getJob(event.jobId);
    result.fold((_) {}, (job) => emit(state.copyWith(job: job)));
  }

  List<JobMessage> _mergeNewestFirst(
    List<JobMessage> current,
    List<JobMessage> incoming,
  ) {
    final byId = {for (final message in current) message.id: message};
    for (final message in incoming) {
      byId[message.id] = message;
    }

    return byId.values.toList()
      ..sort((a, b) {
        final aTime = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        final bTime = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
        return bTime.compareTo(aTime);
      });
  }

  @override
  Future<void> close() async {
    await _messageSubscription?.cancel();
    await _jobUpdateSubscription?.cancel();
    await _reconnectSubscription?.cancel();
    _socketService.leaveJob();
    return super.close();
  }
}
