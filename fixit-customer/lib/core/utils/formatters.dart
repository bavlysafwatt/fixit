import 'package:intl/intl.dart';

String formatDateTime(DateTime dateTime) {
  return DateFormat.yMMMd().add_jm().format(dateTime.toLocal());
}

String formatDate(DateTime dateTime) {
  return DateFormat.yMMMd().format(dateTime.toLocal());
}

String formatTime(DateTime dateTime) {
  return DateFormat.jm().format(dateTime.toLocal());
}
