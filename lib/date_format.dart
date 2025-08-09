import 'package:intl/intl.dart';

String formatDate(String dateStr) {
  DateTime date = DateTime.parse(dateStr);
  String formatted = DateFormat('EEE, MMM d').format(date);
  return formatted;
}
