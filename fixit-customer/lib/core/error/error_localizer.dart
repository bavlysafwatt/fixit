import '../error/exceptions.dart';
import '../../l10n/app_localizations.dart';

/// Turns a backend exception into a friendly, localized message.
String localizeError(GenericException exception, AppLocalizations l10n) {
  return switch (exception) {
    UnauthorizedException() => l10n.invalidCredentials,
    ConflictException() => l10n.phoneTaken,
    NoInternetConnectionException() => l10n.noInternet,
    _ => exception.message,
  };
}
