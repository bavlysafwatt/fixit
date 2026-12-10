import 'dart:io';

import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

const int maxJobPhotos = 5;

class PhotoPickerField extends StatelessWidget {
  const PhotoPickerField({
    super.key,
    required this.photoPaths,
    required this.onAdd,
    required this.onRemove,
    required this.addLabel,
  });

  final List<String> photoPaths;
  final VoidCallback onAdd;
  final ValueChanged<int> onRemove;
  final String addLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (var i = 0; i < photoPaths.length; i++)
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.file(
                  File(photoPaths[i]),
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                ),
              ),
              PositionedDirectional(
                top: 4,
                end: 4,
                child: InkWell(
                  onTap: () => onRemove(i),
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: colorScheme.surface.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.close, size: 14, color: colorScheme.error),
                  ),
                ),
              ),
            ],
          ),
        if (photoPaths.length < maxJobPhotos)
          InkWell(
            onTap: onAdd,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colorScheme.outlineVariant),
                color: colorScheme.surface.withValues(alpha: 0.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.plus, color: colorScheme.primary, size: 22),
                  const SizedBox(height: 4),
                  Text(
                    addLabel,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colorScheme.primary,
                        ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
