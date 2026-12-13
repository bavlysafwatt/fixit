import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/job.dart';
import 'detail_divider.dart';
import 'detail_row.dart';
import 'job_photos_gallery.dart';
import 'job_timeline.dart';
import 'status_chip.dart';
import 'technician_card.dart';

class JobDetailBody extends StatelessWidget {
  const JobDetailBody({
    super.key,
    required this.job,
    required this.onCancel,
    required this.onReview,
    required this.onChat,
  });

  final Job job;
  final VoidCallback onCancel;
  final VoidCallback onReview;
  final VoidCallback onChat;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final sectionTitle = textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w700,
      color: colorScheme.onSurfaceVariant,
    );

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
          child: Row(
            children: [
              StatusChip(status: job.status),
              const Spacer(),
              Text(
                formatDate(job.createdAt),
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        verticalSpace(16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            job.categoryName ?? '',
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ),
        verticalSpace(6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            job.description,
            style: textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ),
        if (job.photos.isNotEmpty) ...[
          verticalSpace(20),
          JobPhotosGallery(photos: job.photos),
        ],
        verticalSpace(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                DetailRow(
                  icon: LucideIcons.mapPin,
                  label: l10n.districtLabel,
                  value: job.districtName ?? '-',
                ),
                const DetailDivider(),
                DetailRow(
                  icon: LucideIcons.house,
                  label: l10n.addressDetailsField,
                  value: job.addressDetails,
                ),
                if (job.preferredTime != null) ...[
                  const DetailDivider(),
                  DetailRow(
                    icon: LucideIcons.calendarClock,
                    label: l10n.preferredTimeLabel,
                    value: formatDateTime(job.preferredTime!),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (job.technician != null) ...[
          verticalSpace(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.technicianLabel, style: sectionTitle),
                verticalSpace(10),
                TechnicianCard(technician: job.technician!),
                verticalSpace(12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onChat,
                    icon: const Icon(LucideIcons.messageCircle, size: 18),
                    label: Text(l10n.chatTitle),
                  ),
                ),
              ],
            ),
          ),
        ],
        verticalSpace(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.timelineTitle, style: sectionTitle),
              verticalSpace(12),
              JobTimeline(entries: job.statusHistory),
            ],
          ),
        ),
        if (job.review != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Icon(LucideIcons.circleCheck, size: 18, color: colorScheme.primary),
                horizontalSpace(8),
                Text(
                  l10n.reviewSubmitted,
                  style: textTheme.bodyMedium?.copyWith(color: colorScheme.primary),
                ),
              ],
            ),
          ),
        if (job.canCancel || job.canReview) ...[
          verticalSpace(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                if (job.canCancel)
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: onCancel,
                      icon: const Icon(LucideIcons.x, size: 18),
                      label: Text(l10n.cancelJob),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colorScheme.error,
                        side: BorderSide(
                          color: colorScheme.error.withValues(alpha: 0.5),
                        ),
                      ),
                    ),
                  ),
                if (job.canCancel && job.canReview) horizontalSpace(12),
                if (job.canReview)
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: onReview,
                      icon: const Icon(LucideIcons.star, size: 18),
                      label: Text(l10n.reviewJob),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
