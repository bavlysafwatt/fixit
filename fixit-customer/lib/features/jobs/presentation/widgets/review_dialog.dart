import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/helpers/spacing.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../l10n/app_localizations.dart';

typedef ReviewResult = ({int rating, String comment});

Future<ReviewResult?> showReviewDialog(BuildContext context) {
  return showDialog<ReviewResult>(
    context: context,
    builder: (_) => const ReviewDialog(),
  );
}

class ReviewDialog extends StatefulWidget {
  const ReviewDialog({super.key});

  @override
  State<ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<ReviewDialog> {
  final TextEditingController _commentController = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(l10n.reviewJob),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              for (var star = 1; star <= 5; star++)
                IconButton(
                  onPressed: () => setState(() => _rating = star),
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    LucideIcons.star,
                    color: star <= _rating
                        ? colorScheme.tertiary
                        : colorScheme.outlineVariant,
                  ),
                ),
            ],
          ),
          verticalSpace(12),
          AppTextField(
            controller: _commentController,
            label: l10n.reviewCommentLabel,
            maxLines: 3,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _rating == 0
              ? null
              : () => Navigator.of(context).pop(
                    (rating: _rating, comment: _commentController.text.trim()),
                  ),
          child: Text(l10n.submitReview),
        ),
      ],
    );
  }
}
