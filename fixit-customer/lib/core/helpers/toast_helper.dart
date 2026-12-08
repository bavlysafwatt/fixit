import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void showSuccessToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.success,
    style: ToastificationStyle.flatColored,
    title: Text(message),
    alignment: AlignmentDirectional.topCenter,
    autoCloseDuration: const Duration(seconds: 3),
    showProgressBar: false,
  );
}

void showErrorToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.error,
    style: ToastificationStyle.flatColored,
    title: Text(message),
    alignment: AlignmentDirectional.topCenter,
    autoCloseDuration: const Duration(seconds: 4),
    showProgressBar: false,
  );
}

void showInfoToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.info,
    style: ToastificationStyle.flatColored,
    title: Text(message),
    alignment: AlignmentDirectional.topCenter,
    autoCloseDuration: const Duration(seconds: 3),
    showProgressBar: false,
  );
}
