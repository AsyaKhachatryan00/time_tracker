import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/constants/storage_keys.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/core/widgets/custom_button.dart';
import 'package:time_tracker/core/widgets/dialog_screen.dart';
import 'package:time_tracker/core/widgets/utils/shared_prefs.dart';
import 'package:time_tracker/service_locator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  RxBool startAnimations = false.obs;
  late AnimationController _opacityController;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _opacityController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _opacityAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(_opacityController)..addListener(updateUi);

    Future.delayed(const Duration(milliseconds: 500), () {
      startAnimations.value = true;
      _opacityController.forward();
    });

    _opacityController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(Duration(microseconds: 3000), () async {
          final isNotificationsOn = locator<SharedPrefs>().getBool(
            StorageKeys.isNotificationsOn,
          );
          if (!isNotificationsOn) {
            openNotDialog();
          }
        });
      }
    });
  }

  void updateUi() {
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    _opacityAnimation.removeListener(updateUi);
    _opacityController.dispose();
  }

  void openNotDialog() {
    showCupertinoDialog<void>(
      context: context,
      builder: (BuildContext context) => DialogScreen(
        onTap: (value) => locator<SharedPrefs>().setBool(
          StorageKeys.isNotificationsOn,
          value,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedOpacity(
            opacity: 1 - _opacityAnimation.value,
            duration: Duration(milliseconds: 500),
            child: Center(
              child: Image.asset(AppImages.splash, width: 122.w, height: 134.h),
            ),
          ),

          AnimatedOpacity(
            opacity: _opacityController.value,
            duration: Duration(milliseconds: 1000),
            child: Stack(
              children: [
                Positioned(
                  height: 471.h,
                  width: 428.w,
                  bottom: 27,
                  left: -26.w,
                  child: Image.asset(
                    AppImages.splash,
                    height: 471.h,
                    width: 428.w,
                  ),
                ),
                Positioned(
                  top: 138.h,
                  width: 343.w,
                  left: 16.w,
                  child: Text.rich(
                    textAlign: TextAlign.center,
                    TextSpan(
                      text: 'Points In',
                      style: Theme.of(context).textTheme.headlineLarge,
                      children: [
                        TextSpan(
                          text: ' Time ',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        TextSpan(
                          text: 'Tracker',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(
                  top: 253.h,
                  left: 16.w,
                  child: CustomButton(
                    data: 'Continue',
                    onTap: () => Get.offAllNamed(RouteLink.main),
                  ),
                ),

                Positioned(
                  top: 59.h,
                  right: 57.w,
                  left: 58.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomButton(
                        data: 'Privacy Policy',
                        width: 99.w,
                        height: 19.h,
                        color: AppColors.white.withValues(alpha: 0.8),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      SizedBox(width: 8.w),
                      CustomButton(
                        width: 99.w,
                        height: 19.h,
                        data: 'Terms of Use',
                        color: AppColors.white.withValues(alpha: 0.8),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
