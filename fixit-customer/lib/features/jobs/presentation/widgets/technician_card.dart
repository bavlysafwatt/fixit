import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/job_technician.dart';

class TechnicianCard extends StatelessWidget {
  const TechnicianCard({super.key, required this.technician});

  final JobTechnician technician;

  String get _initials {
    final parts = technician.name.trim().split(RegExp(r'\s+'));
    return parts
        .take(2)
        .map((part) => part.isEmpty ? '' : part[0])
        .join()
        .toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);
    final average = technician.ratingAverage;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: colorScheme.primaryContainer,
            child: Text(
              _initials,
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          horizontalSpace(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  technician.name,
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                verticalSpace(4),
                Row(
                  children: [
                    Icon(LucideIcons.star, size: 14, color: colorScheme.tertiary),
                    horizontalSpace(4),
                    Text(
                      average != null
                          ? '${average.toStringAsFixed(1)} (${technician.ratingCount})'
                          : l10n.noRatings,
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
