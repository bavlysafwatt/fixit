import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/spacing.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/notifications/push_event.dart';
import '../../../../core/notifications/push_service.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/empty_jobs.dart';
import '../widgets/home_header.dart';
import '../widgets/home_jobs_shimmer.dart';
import '../widgets/job_card.dart';
import '../widgets/jobs_filter_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<HomeCubit>()
        ..load()
        ..startRealtime(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatefulWidget {
  const _HomeView();

  @override
  State<_HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<_HomeView> {
  final ScrollController _scrollController = ScrollController();

  late final PushService _pushService;
  StreamSubscription<PushEvent>? _foregroundSubscription;
  StreamSubscription<PushEvent>? _openedSubscription;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    _pushService = getIt<PushService>();
    _foregroundSubscription = _pushService.foregroundStream.listen(
      _onPushForeground,
    );
    _openedSubscription = _pushService.openedStream.listen(_onPushOpened);
    _pushService.initialize();
  }

  @override
  void dispose() {
    _foregroundSubscription?.cancel();
    _openedSubscription?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onPushForeground(PushEvent event) {
    if (!mounted) return;

    final l10n = AppLocalizations.of(context);
    showInfoToast(
      context,
      event.type == PushEvent.messageNew ? l10n.newMessage : l10n.jobUpdated,
    );
  }

  void _onPushOpened(PushEvent event) {
    if (!mounted) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.push(Routes.jobDetailPath(event.jobId));
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }

    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      context.read<HomeCubit>().loadMore();
    }
  }

  Future<void> _openJob(String jobId) async {
    await context.push(Routes.jobDetailPath(jobId));

    if (mounted) {
      context.read<HomeCubit>().refresh();
    }
  }

  Future<void> _openCreateJob() async {
    await context.push(Routes.createJob);

    if (mounted) {
      context.read<HomeCubit>().refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<HomeCubit, HomeState>(
          listener: (context, state) {
            if (state.status == HomeStatus.failure &&
                state.error != null &&
                state.jobs.isNotEmpty) {
              showErrorToast(context, localizeError(state.error!, l10n));
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                  child: HomeHeader(
                    onProfileTap: () => context.push(Routes.profile),
                  ),
                ),
                JobsFilterBar(
                  selected: state.statusFilter,
                  onSelected: (filter) =>
                      context.read<HomeCubit>().load(statusFilter: filter),
                ),
                Expanded(child: _buildBody(context, state, l10n)),
              ],
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreateJob,
        icon: const Icon(LucideIcons.plus),
        label: Text(l10n.newJob),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    HomeState state,
    AppLocalizations l10n,
  ) {
    if (state.status == HomeStatus.loading) {
      return const HomeJobsShimmer();
    }

    if (state.status == HomeStatus.failure && state.jobs.isEmpty) {
      return ErrorView(
        message: localizeError(state.error!, l10n),
        onRetry: () =>
            context.read<HomeCubit>().load(statusFilter: state.statusFilter),
      );
    }

    if (state.jobs.isEmpty) {
      return EmptyJobs(onCreate: _openCreateJob);
    }

    return RefreshIndicator(
      onRefresh: () => context.read<HomeCubit>().refresh(),
      child: ListView.separated(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 96),
        itemCount: state.jobs.length + (state.hasMore ? 1 : 0),
        separatorBuilder: (_, _) => verticalSpace(12),
        itemBuilder: (context, index) {
          if (index >= state.jobs.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final job = state.jobs[index];
          return JobCard(job: job, onTap: () => _openJob(job.id));
        },
      ),
    );
  }
}
