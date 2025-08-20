import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/core/widgets/custom_button.dart';
import 'package:time_tracker/features/main/controller/main_controller.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late MainController _controller;
  RxBool get _isNotsOn => _controller.isNotsOn;
  RxBool get _isPremium => _controller.isPremium;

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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontSize: 16.sp),
        ),
        shadowColor: AppColors.black.withValues(alpha: 0.1),
        elevation: 2,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 16.h),
          child: Column(
            children: [
              Obx(
                () => _decoration(
                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      'Notifications',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    trailing: Switch(
                      activeThumbColor: AppColors.primary,
                      trackOutlineColor: WidgetStateProperty.all(
                        AppColors.white,
                      ),
                      trackOutlineWidth: WidgetStateProperty.all(0.w),
                      activeTrackColor: AppColors.white,
                      inactiveTrackColor: AppColors.white,
                      inactiveThumbColor: Color(0xFFF4F4F4),
                      value: _isNotsOn.value,
                      onChanged: (value) => _controller.setNots(value),
                    ),
                  ),
                ),
              ),

              _decoration(
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                  child: Text(
                    'Privacy Policy',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
              _decoration(
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                  child: Text(
                    'Terms of Use',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
              Obx(
                () => CustomButton(
                  height: 140.h,
                  width: 343.w,
                  onTap: () =>
                      _isPremium.value ? null : Get.toNamed(RouteLink.premium),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _isPremium.value
                              ? 'Thank You!'
                              : 'Way to \nSupport Us',
                          textAlign: TextAlign.center,
                          style: Theme.of(
                            context,
                          ).textTheme.displaySmall?.copyWith(fontSize: 20.sp),
                        ),
                        Image.asset(
                          _isPremium.value
                              ? AppImages.settings
                              : AppImages.premium,
                          width: 115.w,
                          height: 127.h,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _decoration(Widget child) => Container(
    width: 339.w,
    margin: EdgeInsets.only(bottom: 16.h),
    padding: EdgeInsets.symmetric(horizontal: 15.w),
    decoration: BoxDecoration(
      color: AppColors.whiteSmoke,
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: child,
  );
}
