// Mirrors the backend validation rules.
// Messages become localized keys in Phase 1.

final RegExp _e164Phone = RegExp(r'^\+[1-9]\d{1,14}$');

String? validatePhone(String? value) {
  final phone = value?.trim() ?? '';

  if (phone.isEmpty) {
    return 'Phone is required';
  }

  if (!_e164Phone.hasMatch(phone)) {
    return 'Phone must be in E.164 format (e.g. +201234567890)';
  }

  return null;
}

String? validatePassword(String? value) {
  final password = value ?? '';

  if (password.length < 8) {
    return 'Password must be at least 8 characters';
  }

  if (password.length > 128) {
    return 'Password must be at most 128 characters';
  }

  return null;
}

String? validateName(String? value) {
  final name = value?.trim() ?? '';

  if (name.length < 2) {
    return 'Name must be at least 2 characters';
  }

  if (name.length > 60) {
    return 'Name must be at most 60 characters';
  }

  return null;
}
