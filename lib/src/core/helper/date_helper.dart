import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:nepali_utils/nepali_utils.dart';
import '../localization/calendar_cubit.dart';

class DateHelper {
  /// Format a DateTime into an AD or BS string depending on user preference
  static String format(
    BuildContext context,
    DateTime date, {
    String adFormat = 'yyyy-MM-dd',
    String bsFormat = 'yyyy-MM-dd',
    bool showSuffix = true,
  }) {
    final calendarType = context.read<CalendarCubit>().state;
    final bool isBS = calendarType == CalendarType.bs;
    final String targetFormat = isBS ? bsFormat : adFormat;

    // Check if format contains date components (year, month, or day)
    final bool hasDate =
        targetFormat.contains('y') ||
        targetFormat.contains('M') ||
        targetFormat.contains('d') ||
        targetFormat.contains('E'); // E for day of week

    if (isBS) {
      final nepaliDate = date.toNepaliDateTime();
      final formatted = NepaliDateFormat(bsFormat).format(nepaliDate);
      return (showSuffix && hasDate) ? "$formatted BS" : formatted;
    } else {
      final formatted = DateFormat(adFormat).format(date);
      return (showSuffix && hasDate) ? "$formatted AD" : formatted;
    }
  }

  /// Format directly if you know you want BS
  static String formatBS(
    DateTime date, {
    String format = 'yyyy-MM-dd',
    bool showSuffix = true,
  }) {
    final bool hasDate =
        format.contains('y') ||
        format.contains('M') ||
        format.contains('d') ||
        format.contains('E');
    final formatted = NepaliDateFormat(format).format(date.toNepaliDateTime());
    return (showSuffix && hasDate) ? "$formatted BS" : formatted;
  }
}
