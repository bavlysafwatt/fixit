import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../addresses/domain/entities/address.dart';

class SavedAddressSelector extends StatelessWidget {
  const SavedAddressSelector({
    super.key,
    required this.addresses,
    required this.onSelected,
  });

  final List<Address> addresses;
  final ValueChanged<Address> onSelected;

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) {
      return const SizedBox.shrink();
    }

    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.savedAddressesLabel,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
        ),
        verticalSpace(8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final address in addresses)
              ActionChip(
                avatar: Icon(LucideIcons.house, size: 16, color: colorScheme.primary),
                label: Text(address.label),
                onPressed: () => onSelected(address),
              ),
          ],
        ),
        verticalSpace(16),
      ],
    );
  }
}
