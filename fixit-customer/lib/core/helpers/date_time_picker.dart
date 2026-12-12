import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';
import 'toast_helper.dart';

/// Picks a future date and time. Returns null when cancelled or in the past.
Future<DateTime?> pickFutureDateTime(
  BuildContext context, {
  DateTime? initial,
}) async {
  final now = DateTime.now();
  final firstDate = DateTime(now.year, now.month, now.day);
  final lastDate = now.add(const Duration(days: 365));

  // An existing value may be in the past - clamp it into the valid range.
  var initialDate = initial ?? now.add(const Duration(days: 1));
  if (initialDate.isBefore(firstDate)) {
    initialDate = firstDate;
  } else if (initialDate.isAfter(lastDate)) {
    initialDate = lastDate;
  }

  final date = await showDatePicker(
    context: context,
    initialDate: initialDate,
    firstDate: firstDate,
    lastDate: lastDate,
  );
  if (date == null || !context.mounted) return null;

  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(
      initial ?? now.add(const Duration(hours: 1)),
    ),
  );
  if (time == null || !context.mounted) return null;

  final picked = DateTime(date.year, date.month, date.day, time.hour, time.minute);

  if (!picked.isAfter(DateTime.now())) {
    showErrorToast(context, AppLocalizations.of(context).preferredTimeFuture);
    return null;
  }

  return picked;
}
