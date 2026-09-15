import 'package:intl/intl.dart';

extension DateTimeFormatExtension on DateTime {
  String toFormattedDate() {
    return DateFormat('dd.MM.yyyy').format(this);
  }

  String toShortDate() => DateFormat.MMMMd().format(this);

  String toLongDate() => DateFormat.yMMMMd().format(this);

  static DateTime todayStart() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }
}

extension DateStringFormatExtension on String {
  String toLocalizedDate() {
    if (isEmpty) return '';
    final dt = DateTime.tryParse(this);
    if (dt == null) return this;
    return dt.toShortDate();
  }
}

extension DateTimeNullableFormatExtension on DateTime? {
  String toFormattedDateOrEmpty([String emptyText = '']) {
    if (this == null) return emptyText;
    return this!.toFormattedDate();
  }
}
