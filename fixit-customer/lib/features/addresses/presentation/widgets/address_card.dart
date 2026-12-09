import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/address.dart';

enum _AddressAction { edit, delete }

class AddressCard extends StatelessWidget {
  const AddressCard({
    super.key,
    required this.address,
    required this.onEdit,
    required this.onDelete,
  });

  final Address address;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(LucideIcons.house, size: 20, color: colorScheme.primary),
          ),
          horizontalSpace(14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        address.label,
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    if (address.districtName != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: colorScheme.primary.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          address.districtName!,
                          style: textTheme.labelSmall?.copyWith(color: colorScheme.primary),
                        ),
                      ),
                  ],
                ),
                verticalSpace(6),
                Text(
                  address.details,
                  style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          PopupMenuButton<_AddressAction>(
            icon: const Icon(LucideIcons.ellipsisVertical, size: 20),
            onSelected: (action) {
              switch (action) {
                case _AddressAction.edit:
                  onEdit();
                case _AddressAction.delete:
                  onDelete();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: _AddressAction.edit,
                child: Row(
                  children: [
                    const Icon(LucideIcons.pencil, size: 18),
                    horizontalSpace(12),
                    Text(l10n.editAddress),
                  ],
                ),
              ),
              PopupMenuItem(
                value: _AddressAction.delete,
                child: Row(
                  children: [
                    Icon(LucideIcons.trash2, size: 18, color: colorScheme.error),
                    horizontalSpace(12),
                    Text(
                      l10n.deleteAddress,
                      style: TextStyle(color: colorScheme.error),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
