import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/route/app_navigations.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/core/widgets/dialog_screen.dart';
import 'package:time_tracker/core/widgets/progress_item.dart';
import 'package:time_tracker/features/main/controller/main_controller.dart';
import 'package:time_tracker/features/main/widgets/bottom_navigation.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final MainController _controller;
  RxInt get screenIndex => _controller.screenIndex;
  var now = DateTime.now().obs;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<MainController>()) {
      _controller = Get.find<MainController>();
    } else {
      _controller = Get.put(MainController());
    }
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Stack(
        children: [
          ColorFiltered(
            colorFilter: ColorFilter.mode(
              AppColors.black.withValues(
                alpha: _controller.selectedIndex.value != -1 ? 0.9 : 0,
              ),
              BlendMode.dstOut,
            ),
            child: Scaffold(
              appBar: AppBar(
                centerTitle: false,
                elevation: 2,
                shadowColor: AppColors.black.withValues(alpha: 0.1),
                title: Obx(() {
                  if (_controller.screenIndex.value == 0) {
                    return Row(
                      children: [
                        Text(
                          'Progress',
                          style: Theme.of(context).textTheme.displayLarge,
                        ),
                        Image.asset(
                          AppImages.splash,
                          width: 41.w,
                          height: 46.h,
                        ),
                      ],
                    );
                  }
                  return Text(
                    'Personal calendar',
                    style: Theme.of(context).textTheme.displayLarge,
                  );
                }),
                actionsPadding: EdgeInsets.only(right: 18.w),
                actions: [
                  InkWell(
                    onTap: () => Get.toNamed(RouteLink.settings),
                    child: SvgPicture.asset(
                      AppSvgs.settings,
                      width: 20.w,
                      height: 20.h,
                    ),
                  ),
                ],
              ),
              body: Stack(
                children: [
                  Navigator(
                    key: AppRoute().nested,
                    initialRoute: RouteLink.home,
                    onGenerateRoute: (RouteSettings settings) {
                      return AppRoute().generateNestedRoute(settings);
                    },
                  ),

                  Positioned(
                    bottom: 39.h,
                    height: 53.h,
                    width: 179.w,
                    left: 98.w,
                    child: BottomNavigation(),
                  ),
                ],
              ),
            ),
          ),

          Obx(() {
            if (_controller.selectedIndex.value != -1) {
              final item = _controller.list[_controller.selectedIndex.value];
              final progress = _controller.getProgress(item.date);
              final leftText = _controller.getLeftText(  item.date);

              return Positioned.fill(
                top: _controller.position.value.dy,
                child: GestureDetector(
                  onTap: () => _controller.selectedIndex.value = -1,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProgressItem(
                          label: item.title,
                          start: DateTime(
                            now.value.year,
                            now.value.month,
                            now.value.day,
                          ),
                          targetDate: item.date,
                          progress: progress,
                          leftText: leftText,
                          color: AppColors.white,
                        ),
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  _controller.selectedIndex.value = -1;
                                  showCupertinoDialog(
                                    context: context,
                                    builder: (BuildContext context) => DialogScreen(
                                      title: 'Points In Time Tracker',
                                      content:
                                          'Are you sure you want to delete this date?',
                                      onTap: (value) => value
                                          ? _controller.deleteEntry(item.id)
                                          : null,
                                    ),
                                  );
                                },
                                child: Center(
                                  child: Text(
                                    "Delete",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: AppColors.red,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18.sp,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(
                                    RouteLink.newDate,
                                    arguments: item,
                                  );
                                  _controller.selectedIndex.value = -1;
                                },
                                child: Center(
                                  child: Text(
                                    "Edit",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18.sp,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }

            return SizedBox();
          }),
        ],
      ),
    );
  }
}
