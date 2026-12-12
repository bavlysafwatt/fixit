import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../utils/job_status_label.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    final (Color background, Color foreground) = switch (status) {
      'PENDING' => (colorScheme.tertiaryContainer, colorScheme.onTertiaryContainer),
      'ACCEPTED' || 'ON_THE_WAY' || 'IN_PROGRESS' => (
          colorScheme.primaryContainer,
          colorScheme.onPrimaryContainer,
        ),
      'COMPLETED' => (colorScheme.secondaryContainer, colorScheme.onSecondaryContainer),
      'CANCELLED' => (colorScheme.errorContainer, colorScheme.onErrorContainer),
      _ => (colorScheme.surfaceContainerHighest, colorScheme.onSurfaceVariant),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        jobStatusLabel(status, l10n),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
