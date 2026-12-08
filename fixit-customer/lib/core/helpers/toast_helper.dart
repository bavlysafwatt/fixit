import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

TextStyle? getToastTextStyle(BuildContext context) {
  return Theme.of(context).textTheme.titleSmall;
}

void showSuccessToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.success,
    style: ToastificationStyle.flatColored,
    title: Text(message, style: getToastTextStyle(context)),
    alignment: AlignmentDirectional.bottomCenter,
    autoCloseDuration: const Duration(seconds: 3),
    showProgressBar: true,
  );
}

void showErrorToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.error,
    style: ToastificationStyle.flatColored,
    title: Text(message, style: getToastTextStyle(context)),
    alignment: AlignmentDirectional.bottomCenter,
    autoCloseDuration: const Duration(seconds: 4),
    showProgressBar: true,
  );
}

void showInfoToast(BuildContext context, String message) {
  toastification.show(
    context: context,
    type: ToastificationType.info,
    style: ToastificationStyle.flatColored,
    title: Text(message, style: getToastTextStyle(context)),
    alignment: AlignmentDirectional.bottomCenter,
    autoCloseDuration: const Duration(seconds: 3),
    showProgressBar: true,
  );
}
