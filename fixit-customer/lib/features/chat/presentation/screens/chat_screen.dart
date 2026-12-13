import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/presentation/utils/job_status_label.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widgets/chat_closed_banner.dart';
import '../widgets/chat_input.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, required this.job});

  final Job job;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ChatCubit>()..init(job),
      child: const _ChatView(),
    );
  }
}

class _ChatView extends StatefulWidget {
  const _ChatView();

  @override
  State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    // The list is reversed, so older messages are toward maxScrollExtent.
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 100) {
      context.read<ChatCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<ChatCubit, ChatState>(
      listener: (context, state) {
        if (state.error != null) {
          showErrorToast(context, localizeError(state.error!, l10n));
        }
      },
      builder: (context, state) {
        final job = state.job;
        final technicianId = job?.technician?.id;

        return Scaffold(
          appBar: AppBar(
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job?.technician?.name ?? l10n.chatTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                if (job != null)
                  Text(
                    jobStatusLabel(job.status, l10n),
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
              ],
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: state.status == ChatStatus.loading
                    ? const Center(child: CircularProgressIndicator())
                    : state.messages.isEmpty
                        ? Center(
                            child: Text(
                              l10n.noMessages,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          )
                        : ListView.builder(
                            controller: _scrollController,
                            reverse: true,
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                            itemCount: state.messages.length + (state.hasMore ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index >= state.messages.length) {
                                return const Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Center(
                                    child: SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(strokeWidth: 2),
                                    ),
                                  ),
                                );
                              }

                              final message = state.messages[index];
                              final isMine = message.senderId != technicianId;

                              return MessageBubble(message: message, isMine: isMine);
                            },
                          ),
              ),
              if (state.isWritable)
                ChatInput(
                  enabled: true,
                  isSending: state.isSending,
                  onSend: (text) => context.read<ChatCubit>().send(text),
                )
              else
                const ChatClosedBanner(),
            ],
          ),
        );
      },
    );
  }
}
