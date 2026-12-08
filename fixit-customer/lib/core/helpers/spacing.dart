import 'package:material_ui/material_ui.dart';

SizedBox verticalSpace(double height) => SizedBox(height: height);

SizedBox horizontalSpace(double width) => SizedBox(width: width);

double responsiveFontSize(BuildContext context, double baseSize) {
  final size = MediaQuery.sizeOf(context);
  final scaleFactor = (size.width + size.height) / 1400;
  return baseSize * scaleFactor;
}

double responsiveSpacing(BuildContext context, double baseSpacing) {
  final width = MediaQuery.sizeOf(context).width;
  return baseSpacing * (width / 375);
}

double responsiveSize(
  BuildContext context,
  double baseSize, {
  double min = 0,
  double max = double.infinity,
}) {
  return responsiveSpacing(context, baseSize).clamp(min, max).toDouble();
}
