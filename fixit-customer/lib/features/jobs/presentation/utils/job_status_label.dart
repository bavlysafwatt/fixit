import '../../../../l10n/app_localizations.dart';

String jobStatusLabel(String status, AppLocalizations l10n) {
  return switch (status) {
    'PENDING' => l10n.statusPending,
    'ACCEPTED' => l10n.statusAccepted,
    'ON_THE_WAY' => l10n.statusOnTheWay,
    'IN_PROGRESS' => l10n.statusInProgress,
    'COMPLETED' => l10n.statusCompleted,
    'CANCELLED' => l10n.statusCancelled,
    _ => status,
  };
}
