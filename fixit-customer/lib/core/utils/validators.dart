import '../../l10n/app_localizations.dart';

// Mirrors the backend validation rules.

final RegExp _e164Phone = RegExp(r'^\d{1,14}$');

String? validatePhone(String? value, AppLocalizations l10n) {
  final phone = value?.trim() ?? '';

  if (phone.isEmpty) {
    return l10n.phoneRequired;
  }

  if (!_e164Phone.hasMatch(phone)) {
    return l10n.phoneInvalid;
  }

  return null;
}

String? validatePassword(String? value, AppLocalizations l10n) {
  final password = value ?? '';

  if (password.isEmpty) {
    return l10n.passwordRequired;
  }

  if (password.length < 8) {
    return l10n.passwordTooShort;
  }

  if (password.length > 128) {
    return l10n.passwordTooLong;
  }

  return null;
}

String? validateName(String? value, AppLocalizations l10n) {
  final name = value?.trim() ?? '';

  if (name.length < 2) {
    return l10n.nameTooShort;
  }

  if (name.length > 60) {
    return l10n.nameTooLong;
  }

  return null;
}

String? validateAddressLabel(String? value, AppLocalizations l10n) {
  final label = value?.trim() ?? '';

  if (label.isEmpty) {
    return l10n.required;
  }

  if (label.length > 40) {
    return l10n.addressLabelTooLong;
  }

  return null;
}

String? validateAddressDetails(String? value, AppLocalizations l10n) {
  final details = value?.trim() ?? '';

  if (details.isEmpty) {
    return l10n.required;
  }

  if (details.length > 300) {
    return l10n.addressDetailsTooLong;
  }

  return null;
}

String? validateDescription(String? value, AppLocalizations l10n) {
  final description = value?.trim() ?? '';

  if (description.length < 10) {
    return l10n.descriptionTooShort;
  }

  if (description.length > 2000) {
    return l10n.descriptionTooLong;
  }

  return null;
}
