import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/error/error_localizer.dart';
import '../../../../core/helpers/toast_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../dependency_injection.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/job.dart';
import '../cubit/job_detail_cubit.dart';
import '../cubit/job_detail_state.dart';
import '../widgets/job_detail_body.dart';
import '../widgets/review_dialog.dart';

class JobDetailScreen extends StatelessWidget {
  const JobDetailScreen({super.key, required this.jobId});

  final String jobId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<JobDetailCubit>()..load(jobId),
      child: _JobDetailView(jobId: jobId),
    );
  }
}

class _JobDetailView extends StatelessWidget {
  const _JobDetailView({required this.jobId});

  final String jobId;

  Future<void> _confirmCancel(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.cancelJob),
          content: Text(l10n.cancelJobConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: colorScheme.error),
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.cancelJob),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      await context.read<JobDetailCubit>().cancel();
    }
  }

  Future<void> _openReview(BuildContext context) async {
    final result = await showReviewDialog(context);

    if (result != null && context.mounted) {
      await context
          .read<JobDetailCubit>()
          .review(rating: result.rating, comment: result.comment);
    }
  }

  Future<void> _openEdit(BuildContext context, Job job) async {
    final updated = await context.push<bool>(Routes.editJobPath(job.id), extra: job);

    if (updated == true && context.mounted) {
      await context.read<JobDetailCubit>().load(job.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return BlocConsumer<JobDetailCubit, JobDetailState>(
      listener: (context, state) {
        if (state.status == JobDetailStatus.cancelled) {
          showSuccessToast(context, l10n.jobCancelled);
        }

        if (state.status == JobDetailStatus.reviewed) {
          showSuccessToast(context, l10n.reviewSubmitted);
        }

        if (state.status == JobDetailStatus.failure && state.error != null) {
          showErrorToast(context, localizeError(state.error!, l10n));
        }
      },
      builder: (context, state) {
        final job = state.job;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.jobDetailsTitle),
            actions: [
              if (job != null && job.canEdit)
                IconButton(
                  onPressed: () => _openEdit(context, job),
                  icon: const Icon(LucideIcons.pencil),
                  tooltip: l10n.editJob,
                ),
            ],
          ),
          body: job == null
              ? (state.status == JobDetailStatus.failure && state.error != null
                  ? ErrorView(
                      message: localizeError(state.error!, l10n),
                      onRetry: () => context.read<JobDetailCubit>().load(jobId),
                    )
                  : const Center(child: CircularProgressIndicator()))
              : JobDetailBody(
                  job: job,
                  onCancel: () => _confirmCancel(context),
                  onReview: () => _openReview(context),
                  onChat: () => context.push(Routes.chatPath(job.id), extra: job),
                ),
        );
      },
    );
  }
}
