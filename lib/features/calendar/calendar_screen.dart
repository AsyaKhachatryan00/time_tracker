import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/core/widgets/custom_button.dart';
import 'package:time_tracker/core/widgets/progress_item.dart';
import 'package:time_tracker/features/home/controller/time_controller.dart';
import 'package:time_tracker/features/main/controller/main_controller.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late final MainController _controller;
  late final TimeController _timeController;
  Rx<DateTime> get now => _timeController.now;
  RxInt get _selectedIndex => _controller.selectedIndex;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<MainController>()) {
      _controller = Get.find<MainController>();
    } else {
      _controller = Get.put(MainController());
    }

    if (Get.isRegistered<TimeController>()) {
      _timeController = Get.find<TimeController>();
    } else {
      _timeController = Get.put(TimeController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: () => _selectedIndex.value = -1,
          child: Obx(() {
            if (_controller.list.isEmpty) {
              return Column(
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(84.5.w, 213.5, 84.5, 10.h),
                    child: Text(
                      'There are no important dates or events here yet.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w300,
                        color: AppColors.black.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  Image.asset(AppImages.main, width: 70.w, height: 77.h),
                  SizedBox(height: 10.h),
                  CustomButton(
                    data: 'Add date',
                    onTap: () => Get.toNamed(RouteLink.newDate),
                  ),
                ],
              );
            }

            return Padding(
              padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 108.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: _controller.list.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        if (_controller.itemKeys.length <= index) {
                          _controller.itemKeys.add(GlobalKey());
                        }
                        final itemKey = _controller.itemKeys[index];

                        final item = _controller.list[index];
                        return GestureDetector(
                          key: itemKey,
                          onLongPress: () {
                            _selectedIndex.value = index;
                            final RenderBox box =
                                itemKey.currentContext!.findRenderObject()
                                    as RenderBox;
                            _controller.position = box
                                .localToGlobal(Offset.zero)
                                .obs;
                          },
                          child: Obx(() {
                            return ProgressItem(
                              label: item.title,
                              start: DateTime(
                                now.value.year,
                                now.value.month,
                                now.value.day,
                              ),
                              targetDate: item.date,
                              progress: _controller.getProgress(item.date),
                              leftText: _controller.getLeftText(item.date),
                            );
                          }),
                        );
                      },
                    ),
                  ),
                  CustomButton(
                    onTap: () => Get.toNamed(RouteLink.newDate),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Add date',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        SizedBox(width: 10.w),
                        Image.asset(AppImages.main, width: 37.w, height: 40.h),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ],
    );
  }
}
