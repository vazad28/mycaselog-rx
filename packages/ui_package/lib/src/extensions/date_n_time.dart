import 'package:intl/intl.dart';

extension DateTimeExt on DateTime {
  String format(DateFormat format) {
    return format.format(this);
  }

  String formatYMD() {
    return DateFormat('yyyy-MM-dd').format(this);
  }

  String formatHMS() {
    return DateFormat.yMMMMd().add_jm().format(this);
  }

  String formatMDY() {
    return DateFormat('MMM dd, yyyy').format(this);
  }

  String formatHMJ() {
    return DateFormat.jm().format(this);
  }

  bool get isToday {
    final now = DateTime.now();
    return now.day == day && now.month == month && now.year == year;
  }
}

extension DateFromIntExt on int {
  String format(String format) {
    return DateFormat(format).format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  String formatYMD() {
    return DateFormat('yyyy-MM-dd')
        .format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  String formatYMMMD() {
    return DateFormat('yMMMd')
        .format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  String formatHMS() {
    return DateFormat.yMMMMd()
        .add_jm()
        .format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  String formatHM() {
    return DateFormat.jm().format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  String formatMDY() {
    return DateFormat('MMM dd, yyyy')
        .format(DateTime.fromMillisecondsSinceEpoch(this));
  }

  bool isToday() {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(this);
    final now = DateTime.now();
    return now.day == dateTime.day &&
        now.month == dateTime.month &&
        now.year == dateTime.year;
  }
}

extension TimestampFromStringExt on String {
  int timestampFromYMD() {
    final dateTime = DateFormat('yyyy-MM-dd').parse(this);
    return dateTime.millisecondsSinceEpoch;
  }
}

/// Time ago extension
extension TimeAgoExtension on int {
  String timeAgo({int? fromTimestamp, bool extended = false, String? suffix}) {
    final now = fromTimestamp == null
        ? DateTime.now()
        : DateTime.fromMillisecondsSinceEpoch(fromTimestamp);
    final dateTime = DateTime.fromMillisecondsSinceEpoch(this);

    var diff = now.difference(dateTime);
    if (diff.isNegative) diff = -diff;

    var minutes = diff.inMinutes;
    final years = minutes ~/ (60 * 24 * 365);
    minutes %= 60 * 24 * 365;

    final months = minutes ~/ (60 * 24 * 30);
    minutes %= 60 * 24 * 30;

    final weeks = minutes ~/ (60 * 24 * 7);
    minutes %= 60 * 24 * 7;

    final days = minutes ~/ (60 * 24);
    minutes %= 60 * 24;

    final hours = minutes ~/ 60;
    minutes %= 60;

    final parts = <String>[];
    if (years > 0) parts.add('${years}y');
    if (months > 0) parts.add('${months}m');
    if (weeks > 0) parts.add('${weeks}w');
    if (days > 0) parts.add('${days}d');
    if (hours > 0) parts.add('${hours}h');
    if (minutes > 0 && days == 0) parts.add('${minutes}min');

    return parts.isEmpty ? '0 min' : parts.join(' ');
  }
}
