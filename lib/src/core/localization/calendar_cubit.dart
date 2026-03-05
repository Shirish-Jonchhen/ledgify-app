import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum CalendarType { ad, bs }

class CalendarCubit extends Cubit<CalendarType> {
  CalendarCubit() : super(CalendarType.ad) {
    _loadSavedCalendar();
  }

  static const String _calendarKey = 'selected_calendar';

  Future<void> _loadSavedCalendar() async {
    final prefs = await SharedPreferences.getInstance();
    final calendarType = prefs.getString(_calendarKey);
    if (calendarType != null) {
      if (calendarType == 'bs') {
        emit(CalendarType.bs);
      } else {
        emit(CalendarType.ad);
      }
    }
  }

  Future<void> changeCalendar(CalendarType type) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_calendarKey, type == CalendarType.bs ? 'bs' : 'ad');
    emit(type);
  }
}
