import 'package:intl/intl.dart';

const _symbols = <String, String>{
  'USD': r'$',
  'EUR': '€',
  'GBP': '£',
  'INR': '₹',
  'JPY': '¥',
  'CAD': r'C$',
  'AUD': r'A$',
};

String currencySymbol(String code) => _symbols[code.toUpperCase()] ?? '$code ';

String formatMoney(int minor, String currencyCode, {bool showSign = false}) {
  final value = minor / 100;
  final code = currencyCode.toUpperCase();
  final format = NumberFormat.currency(
    locale: code == 'INR' ? 'en_IN' : null,
    symbol: currencySymbol(currencyCode),
    decimalDigits: 2,
  );
  final text = format.format(value.abs());
  if (!showSign) return value < 0 ? '-$text' : text;
  if (value > 0) return '+$text';
  if (value < 0) return '-$text';
  return text;
}

String compactMoney(int minor, String currencyCode) {
  final value = minor / 100;
  final format = NumberFormat.compactCurrency(
    symbol: currencySymbol(currencyCode),
    decimalDigits: value.abs() >= 1000 ? 1 : 0,
  );
  return format.format(value);
}

String shortDate(DateTime date) => DateFormat('MMM d').format(date.toLocal());

String monthLabel(DateTime date) => DateFormat('MMMM yyyy').format(date);

String weekdayDate(DateTime date) => DateFormat('EEE, MMM d').format(date);

String relativeDay(DateTime date) {
  final now = DateTime.now();
  final local = date.toLocal();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(local.year, local.month, local.day);
  final diff = day.difference(today).inDays;
  if (diff == 0) return 'Today';
  if (diff == -1) return 'Yesterday';
  if (diff == 1) return 'Tomorrow';
  if (diff < 0) return '${shortDate(local)} · ${-diff}d ago';
  return '${shortDate(local)} · in ${diff}d';
}

String initials(String? name, {String fallback = 'S'}) {
  final value = (name ?? '').trim();
  if (value.isEmpty) return fallback;
  final parts = value.split(RegExp(r'\s+'));
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return (parts.first.substring(0, 1) + parts.last.substring(0, 1))
      .toUpperCase();
}

int? parseMinorAmount(String value) {
  final cleaned = value
      .replaceAll(',', '')
      .replaceAll(RegExp(r'[^\d.\-]'), '')
      .trim();
  if (cleaned.isEmpty) return null;
  final negative = cleaned.startsWith('-');
  final unsigned = negative ? cleaned.substring(1) : cleaned;
  if (unsigned.isEmpty) return null;
  final parts = unsigned.split('.');
  if (parts.length > 2) return null;
  final whole = parts[0].isEmpty ? 0 : int.tryParse(parts[0]);
  if (whole == null) return null;
  var frac = 0;
  if (parts.length == 2 && parts[1].isNotEmpty) {
    final padded = parts[1].padRight(2, '0').substring(0, 2);
    final parsedFrac = int.tryParse(padded);
    if (parsedFrac == null) return null;
    frac = parsedFrac;
  }
  final minor = whole * 100 + frac;
  return negative ? -minor : minor;
}
