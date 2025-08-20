import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/features/main/controller/main_controller.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final MainController controller = Get.isRegistered()
        ? Get.find<MainController>()
        : Get.put(MainController());

    final RxInt index = controller.screenIndex;

    return Obx(
      () => Container(
        height: 53.h,
        padding: EdgeInsets.symmetric(horizontal: 45.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.25),
              blurRadius: 4.r,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                index.value = 0;
                Get.offNamed(RouteLink.home, id: 1);
              },
              child: SvgPicture.asset(
                index.value == 0 ? AppSvgs.homeSel : AppSvgs.home,
                fit: BoxFit.none,
                width: 27.w,
                height: 27.h,
              ),
            ),
            InkWell(
              onTap: () {
                index.value = 1;
                Get.offNamed(RouteLink.calendar, id: 1);
              },
              child: SvgPicture.asset(
                index.value == 1 ? AppSvgs.calendarSel : AppSvgs.calendar,
                fit: BoxFit.none,
                width: 27.w,
                height: 27.h,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
