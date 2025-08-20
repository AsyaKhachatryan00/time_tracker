import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/widgets/custom_button.dart';
import 'package:time_tracker/features/main/controller/main_controller.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MainController controller = Get.isRegistered()
        ? Get.find<MainController>()
        : Get.put(MainController());

    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        shadowColor: AppColors.black.withValues(alpha: 0.1),
        title: Text(
          'Restore',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontSize: 16.sp),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(16.w, 34.h, 16.w, 0),
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Way to \nSupport us',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15.h, bottom: 40.h),
                  child: CustomButton(
                    data: 'Support for \$0.49',
                    onTap: controller.setPremium,
                  ),
                ),
                Image.asset(AppImages.premium, width: 428.w, height: 471.h),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
