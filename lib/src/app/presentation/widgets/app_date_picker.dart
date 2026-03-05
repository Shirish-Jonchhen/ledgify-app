import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:nepali_utils/nepali_utils.dart';
import '../../../core/localization/calendar_cubit.dart';

Future<DateTime?> showAppDatePicker({
  required BuildContext context,
  required DateTime initialDate,
  required DateTime firstDate,
  required DateTime lastDate,
  Widget Function(BuildContext, Widget?)? builder,
}) async {
  final isBs = context.read<CalendarCubit>().state == CalendarType.bs;

  if (isBs) {
    // Avoid out-of-range parameters for Nepali calendar
    NepaliDateTime initialNepali;
    try {
      initialNepali = initialDate.toNepaliDateTime();
    } catch (_) {
      initialNepali = NepaliDateTime.now();
    }

    NepaliDateTime firstNepali;
    try {
      firstNepali = firstDate.toNepaliDateTime();
    } catch (_) {
      firstNepali = NepaliDateTime(2000, 1, 1);
    }

    NepaliDateTime lastNepali;
    try {
      lastNepali = lastDate.toNepaliDateTime();
    } catch (_) {
      lastNepali = NepaliDateTime(2099, 12, 30);
    }

    final picked = await showNepaliDatePicker(
      context: context,
      initialDate: initialNepali,
      firstDate: firstNepali,
      lastDate: lastNepali,
      builder: builder,
    );
    return picked?.toDateTime();
  } else {
    return await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: builder,
    );
  }
}

Future<DateTimeRange?> showAppDateRangePicker({
  required BuildContext context,
  required DateTime firstDate,
  required DateTime lastDate,
  DateTimeRange? initialDateRange,
  Widget Function(BuildContext, Widget?)? builder,
}) async {
  final isBs = context.read<CalendarCubit>().state == CalendarType.bs;

  if (isBs) {
    NepaliDateTime firstNepali;
    try {
      firstNepali = firstDate.toNepaliDateTime();
    } catch (_) {
      firstNepali = NepaliDateTime(2000, 1, 1);
    }

    NepaliDateTime lastNepali;
    try {
      lastNepali = lastDate.toNepaliDateTime();
    } catch (_) {
      lastNepali = NepaliDateTime(2099, 12, 30);
    }

    DateTimeRange<NepaliDateTime>? initialNepaliRange;
    if (initialDateRange != null) {
      try {
        initialNepaliRange = DateTimeRange<NepaliDateTime>(
          start: initialDateRange.start.toNepaliDateTime(),
          end: initialDateRange.end.toNepaliDateTime(),
        );
      } catch (_) {
        initialNepaliRange = null;
      }
    }

    final picked = await showNepaliDateRangePicker(
      context: context,
      firstDate: firstNepali,
      lastDate: lastNepali,
      initialDateRange: initialNepaliRange,
      builder: builder,
    );

    if (picked != null) {
      return DateTimeRange(
        start: picked.start.toDateTime(),
        end: picked.end.toDateTime(),
      );
    }
    return null;
  } else {
    return await showDateRangePicker(
      context: context,
      firstDate: firstDate,
      lastDate: lastDate,
      initialDateRange: initialDateRange,
      builder: builder,
    );
  }
}
