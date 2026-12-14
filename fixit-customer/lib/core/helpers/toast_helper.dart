import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

/// Shared toast renderer. Uses the app theme colors so it stays readable in
/// both light and dark mode (the built-in colored style is always light).
void _showToast(
  BuildContext context, {
  required String message,
  required ToastificationType type,
  required Color accent,
  Duration duration = const Duration(seconds: 3),
}) {
  final colorScheme = Theme.of(context).colorScheme;

  toastification.show(
    context: context,
    type: type,
    style: ToastificationStyle.flat,
    title: Text(message),
    alignment: AlignmentDirectional.bottomCenter,
    autoCloseDuration: duration,
    showProgressBar: false,
    primaryColor: accent,
    backgroundColor: colorScheme.surfaceContainerHigh,
    foregroundColor: colorScheme.onSurface,
    borderSide: BorderSide(color: accent.withValues(alpha: 0.35)),
  );
}

void showSuccessToast(BuildContext context, String message) {
  _showToast(
    context,
    message: message,
    type: ToastificationType.success,
    accent: Theme.of(context).colorScheme.primary,
  );
}

void showErrorToast(BuildContext context, String message) {
  _showToast(
    context,
    message: message,
    type: ToastificationType.error,
    accent: Theme.of(context).colorScheme.error,
    duration: const Duration(seconds: 4),
  );
}

void showInfoToast(BuildContext context, String message) {
  _showToast(
    context,
    message: message,
    type: ToastificationType.info,
    accent: Theme.of(context).colorScheme.tertiary,
  );
}
