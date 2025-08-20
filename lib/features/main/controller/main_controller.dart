import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:time_tracker/core/confing/constants/storage_keys.dart';
import 'package:time_tracker/core/widgets/utils/shared_prefs.dart';
import 'package:time_tracker/models/calendar.dart';
import 'package:time_tracker/service_locator.dart';
import 'package:uuid/uuid.dart';

class MainController extends GetxController {
  final storage = locator<SharedPrefs>();

  RxBool isPremium = false.obs;
  RxBool isNotsOn = true.obs;

  final RxInt screenIndex = 0.obs;
  final RxInt selectedIndex = RxInt(-1);

  final RxList<Calendar> list = <Calendar>[].obs;

  var now = DateTime.now().obs;
  final List<GlobalKey> itemKeys = [];
  Rx<Offset> position = Offset(0, 0).obs;

  @override
  void onInit() {
    super.onInit();
    storage.init().then((_) async {
      getPremium();
      isNotsOn.value = getNots();
    });
  }

  void getPremium() {
    isPremium.value = storage.getBool(StorageKeys.isPremium);
  }

  Future<void> setPremium() async {
    isPremium.value = await storage.setBool(StorageKeys.isPremium, true);
    Get.back();
  }

  bool getNots() => storage.getBool(StorageKeys.isNotificationsOn);

  Future<void> setNots(bool value) async {
    await storage.setBool(StorageKeys.isNotificationsOn, value);
    isNotsOn.value = value;
  }

  void saveEntry(String? id, FormGroup formGroup) {
    final title = formGroup.control('title').value;
    final date = formGroup.control('date').value;
    final entry = Calendar(
      id: id ?? const Uuid().v4(),
      title: title,
      date: date,
    );

    if (id == null) {
      list
        ..add(entry)
        ..refresh();
    } else {
      final index = list.indexWhere((tip) => entry.id == id);
      if (index != -1) {
        list
          ..removeAt(index)
          ..insert(index, entry)
          ..refresh();
      }
    }
    update();
    Get.back();
  }

  void deleteEntry(String id) {
    final index = list.indexWhere((tip) => tip.id == id);
    if (index != -1) {
      list
        ..removeAt(index)
        ..refresh();
    }
  }

  double getProgress(DateTime targetDate) {
    DateTime nextDate = DateTime(
      now.value.year,
      targetDate.month,
      targetDate.day,
      targetDate.hour,
      targetDate.minute,
    );
    if (nextDate.isBefore(now.value)) {
      nextDate = DateTime(
        now.value.year + 1,
        targetDate.month,
        targetDate.day,
        targetDate.hour,
        targetDate.minute,
      );
    }
    final startOfCycle = DateTime(
      nextDate.year - 1,
      nextDate.month,
      nextDate.day,
      nextDate.hour,
      nextDate.minute,
    );
    final total = nextDate
        .difference(targetDate.isBefore(now.value) ? startOfCycle : now.value)
        .inSeconds;
    final passed = now.value
        .difference(targetDate.isBefore(now.value) ? startOfCycle : now.value)
        .inSeconds;

    return (passed / total).clamp(0.0, 1.0);
  }

  String getLeftText(DateTime targetDate) {
    DateTime nextDate = DateTime(
      now.value.year,
      targetDate.month,
      targetDate.day,
      targetDate.hour,
      targetDate.minute,
    );
    if (nextDate.isBefore(now.value)) {
      nextDate = DateTime(
        now.value.year + 1,
        targetDate.month,
        targetDate.day,
        targetDate.hour,
        targetDate.minute,
      );
    }
    final left = nextDate.difference(now.value);
    if (left.inDays > 0) {
      return "${left.inDays} days left";
    } else if (left.inHours > 0) {
      return left.inHours >= 1
          ? "${left.inHours + 1} hours left"
          : "${left.inHours} hours left";
    } else if (left.inMinutes > 0) {
      return left.inMinutes >= 1
          ? "${left.inMinutes + 1} minutes left"
          : "${left.inMinutes} minutes left";
    } else {
      return "${left.inSeconds} seconds left";
    }
  }
}
