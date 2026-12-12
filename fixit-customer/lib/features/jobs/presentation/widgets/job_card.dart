import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/job.dart';
import 'status_chip.dart';

class JobCard extends StatelessWidget {
  const JobCard({super.key, required this.job, required this.onTap});

  final Job job;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final mutedStyle = textTheme.labelSmall?.copyWith(color: colorScheme.onSurfaceVariant);

    return Material(
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(LucideIcons.wrench, size: 20, color: colorScheme.primary),
                  ),
                  horizontalSpace(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.categoryName ?? '',
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        verticalSpace(2),
                        Text(
                          job.districtName ?? '',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  StatusChip(status: job.status),
                ],
              ),
              verticalSpace(12),
              Text(
                job.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium,
              ),
              verticalSpace(10),
              Row(
                children: [
                  Icon(LucideIcons.calendar, size: 14, color: colorScheme.onSurfaceVariant),
                  horizontalSpace(6),
                  Text(formatDate(job.createdAt), style: mutedStyle),
                  const Spacer(),
                  if (job.photos.isNotEmpty) ...[
                    Icon(LucideIcons.image, size: 14, color: colorScheme.onSurfaceVariant),
                    horizontalSpace(4),
                    Text('${job.photos.length}', style: mutedStyle),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
