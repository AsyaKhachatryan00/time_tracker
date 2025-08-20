import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/features/home/controller/time_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TimeController _controller;
  DateTime get now => _controller.now.value;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<TimeController>()) {
      _controller = Get.find<TimeController>();
    } else {
      _controller = Get.put(TimeController());
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Obx(
            () => Column(
              children: [
                buildProgressItem(
                  label: "🕑 Next minute",
                  start: DateTime(
                    now.year,
                    now.month,
                    now.day,
                    now.hour,
                    now.minute,
                  ),
                  end: DateTime(
                    now.year,
                    now.month,
                    now.day,
                    now.hour,
                    now.minute + 1,
                  ),
                  now: now,
                ),
                buildProgressItem(
                  label: "🕑 Next hour",
                  start: DateTime(now.year, now.month, now.day, now.hour),
                  end: DateTime(
                    now.year,
                    now.month,
                    now.day,
                    now.hour,
                  ).add(Duration(hours: 1)),
                  now: now,
                ),
                buildProgressItem(
                  label: "🌅 Next day",
                  start: DateTime(now.year, now.month, now.day),
                  end: DateTime(
                    now.year,
                    now.month,
                    now.day,
                  ).add(Duration(days: 1)),
                  now: now,
                ),
                buildProgressItem(
                  label: "📅 Next month",
                  start: DateTime(now.year, now.month),
                  end: DateTime(now.year, now.month + 1),
                  now: now,
                ),
                buildProgressItem(
                  label: "🎆 Next year",
                  start: DateTime(now.year),
                  end: DateTime(now.year + 1),
                  now: now,
                ),
                buildProgressItem(
                  label: "💑 Next Valentine's Day",
                  start: DateTime(now.year, 1, 1), // start of the year
                  end: DateTime(
                    now.year +
                        (now.month > 2 || (now.month == 2 && now.day > 14)
                            ? 1
                            : 0),
                    2,
                    14,
                  ),
                  now: now,
                ),
                buildProgressItem(
                  label: "🍀 Next Saint Patrick's Day",
                  start: DateTime(now.year, 1, 1),
                  end: DateTime(
                    now.year +
                        (now.month > 3 || (now.month == 3 && now.day > 17)
                            ? 1
                            : 0),
                    3,
                    17,
                  ),
                  now: now,
                ),

                buildProgressItem(
                  label: "🐇 Next Easter",
                  start: DateTime(now.year),
                  end: _controller.nextEaster(),
                  now: now,
                ),
                buildProgressItem(
                  label: "👻 Next Halloween",
                  start: DateTime(now.year, 1, 1),
                  end: DateTime(
                    now.year +
                        (now.month > 10 || (now.month == 10 && now.day > 31)
                            ? 1
                            : 0),
                    10,
                    31,
                  ),
                  now: now,
                ),
                buildProgressItem(
                  label: "🎅 Next Christmas",
                  start: DateTime(now.year, 1, 1),
                  end: DateTime(
                    now.year +
                        (now.month > 12 || (now.month == 12 && now.day > 25)
                            ? 1
                            : 0),
                    12,
                    25,
                  ),
                  now: now,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildProgressItem({
    required String label,
    required DateTime start,
    required DateTime end,
    required DateTime now,
  }) {
    final total = end.difference(start).inSeconds;
    final passed = now.difference(start).inSeconds;
    final left = end.difference(now);

    double progress = (passed / total).clamp(0.0, 1.0);

    String leftText;
    if (left.inDays > 0) {
      leftText = "${left.inDays} days left";
    } else if (left.inHours > 0) {
      leftText = left.inHours >= 1
          ? "${left.inHours + 1} hours left"
          : "${left.inHours} hours left";
    } else if (left.inMinutes > 0) {
      leftText = left.inMinutes >= 1
          ? "${left.inMinutes + 1} minutes left"
          : "${left.inMinutes} minutes left";
    } else {
      leftText = "${left.inSeconds} seconds left";
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: Theme.of(context).textTheme.headlineSmall),
              Text(leftText, style: Theme.of(context).textTheme.displaySmall),
            ],
          ),
          SizedBox(height: 5.h),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 2.r,
                  color: AppColors.black.withValues(alpha: 0.25),
                  offset: Offset(0, 2),
                ),
              ],
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: LinearProgressIndicator(
              value: progress,
              borderRadius: BorderRadius.circular(10.r),
              minHeight: 20.h,
              backgroundColor: Color(0xFFEAE6E3),
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
