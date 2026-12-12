import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../utils/job_status_label.dart';

class JobsFilterBar extends StatelessWidget {
  const JobsFilterBar({super.key, required this.selected, required this.onSelected});

  final String? selected;
  final ValueChanged<String?> onSelected;

  static const List<String?> _filters = [
    null,
    'PENDING',
    'ACCEPTED',
    'ON_THE_WAY',
    'IN_PROGRESS',
    'COMPLETED',
    'CANCELLED',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SizedBox(
      height: 56,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        itemCount: _filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = _filters[index];

          return ChoiceChip(
            label: Text(filter == null ? l10n.allJobs : jobStatusLabel(filter, l10n)),
            selected: selected == filter,
            onSelected: (_) => onSelected(filter),
          );
        },
      ),
    );
  }
}
