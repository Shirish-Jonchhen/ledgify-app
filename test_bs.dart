import 'package:nepali_utils/nepali_utils.dart';

void main() {
  final now = DateTime.now();
  final nowBs = now.toNepaliDateTime();
  for (int i = 0; i < 12; i++) {
    int m = nowBs.month - i;
    int y = nowBs.year;
    if (m <= 0) {
      m += 12;
      y -= 1;
    }
    final d = NepaliDateTime(y, m);
    print('$y-$m -> ${NepaliDateFormat("MMM").format(d)}');
  }
}
