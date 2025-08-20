import 'dart:async';
import 'package:get/get.dart';

class TimeController extends GetxController {
  var now = DateTime.now().obs;
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      now.value = DateTime.now();
    });
  }

  DateTime _calculateEaster(int year) {
    int a = year % 19;
    int b = year ~/ 100;
    int c = year % 100;
    int d = b ~/ 4;
    int e = b % 4;
    int f = (b + 8) ~/ 25;
    int g = (b - f + 1) ~/ 3;
    int h = (19 * a + b - d - g + 15) % 30;
    int i = c ~/ 4;
    int k = c % 4;
    int l = (32 + 2 * e + 2 * i - h - k) % 7;
    int m = (a + 11 * h + 22 * l) ~/ 451;
    int month = ((h + l - 7 * m + 114) ~/ 31);
    int day = ((h + l - 7 * m + 114) % 31) + 1;

    return DateTime(year, month, day);
  }

  DateTime nextEaster() {
    DateTime easterThisYear = _calculateEaster(now.value.year);
    if (easterThisYear.isBefore(now.value)) {
      return _calculateEaster(now.value.year + 1);
    } else {
      return easterThisYear;
    }
  }

 @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}
