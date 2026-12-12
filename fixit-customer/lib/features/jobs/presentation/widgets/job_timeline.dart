import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/job_status_entry.dart';
import '../utils/job_status_label.dart';

class JobTimeline extends StatelessWidget {
  const JobTimeline({super.key, required this.entries});

  final List<JobStatusEntry> entries;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    final sorted = [...entries]
      ..sort(
        (a, b) => (a.changedAt ?? DateTime(0)).compareTo(b.changedAt ?? DateTime(0)),
      );

    return Column(
      children: [
        for (var i = 0; i < sorted.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      margin: const EdgeInsets.only(top: 3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: i == sorted.length - 1
                            ? colorScheme.primary
                            : colorScheme.outlineVariant,
                      ),
                    ),
                    if (i < sorted.length - 1)
                      Expanded(
                        child: Container(
                          width: 2,
                          margin: const EdgeInsets.symmetric(vertical: 2),
                          color: colorScheme.outlineVariant.withValues(alpha: 0.6),
                        ),
                      ),
                  ],
                ),
                horizontalSpace(12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          jobStatusLabel(sorted[i].status, l10n),
                          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        if (sorted[i].changedAt != null)
                          Text(
                            formatDateTime(sorted[i].changedAt!),
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
