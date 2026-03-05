import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _zeroDecimals =
      NumberFormat('#,##,##0', 'en_IN');
  static final NumberFormat _twoDecimals =
      NumberFormat('#,##,##0.00', 'en_IN');

  static double _toDouble(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }

  static String format(dynamic value,
      {bool withDecimals = false, bool abbreviateLargeNumbers = false}) {
    final number = _toDouble(value);
    if (abbreviateLargeNumbers && number.abs() >= 100000) {
      return _abbreviate(number, withDecimals);
    }
    return (withDecimals ? _twoDecimals : _zeroDecimals).format(number.abs());
  }

  static String _abbreviate(double number, bool withDecimals) {
    final abs = number.abs();
    String suffix;
    double divisor;
    if (abs >= 10000000) {
      suffix = ' Cr';
      divisor = 10000000;
    } else {
      suffix = ' L';
      divisor = 100000;
    }
    final value = abs / divisor;
    final formatted = withDecimals
        ? value.toStringAsFixed(2)
        : value.toStringAsFixed(2);
    return '$formatted$suffix';
  }
}
