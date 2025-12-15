import 'package:intl/intl.dart';

class AppFormatters {
  static String formateDate(DateTime? date) {
    date ??= DateTime.now();

    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String formateDateInString(DateTime? date) {
    date ??= DateTime.now();

    return '${AppFormatters.monthName(date.month)} ${date.day}, ${date.year}';
  }

  static String monthName(int month) {
    const months = [
      '', // Placeholder for 0 index
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    if (month < 1 || month > 12) return '';
    return months[month];
  }
}
