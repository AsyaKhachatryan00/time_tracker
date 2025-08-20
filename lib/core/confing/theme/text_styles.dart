import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';

final class AppTextStyle {
  AppTextStyle._();

  static TextStyle headlineLarge = TextStyle(
    fontFamily: 'FunnelDisplay',
    fontSize: 40.sp,
    height: 1,
    fontWeight: FontWeight.w500,
    letterSpacing: 0,
    color: AppColors.black,
  );

  static TextStyle headlineMedium = TextStyle(
    fontFamily: 'FunnelDisplay',
    fontWeight: FontWeight.w700,
    fontSize: 40.sp,
    height: 1,
    letterSpacing: 0,
    color: AppColors.primary,
  );

  static TextStyle headlineSmall = TextStyle(
    fontFamily: 'FunnelDisplay',
    fontWeight: FontWeight.w500,
    fontSize: 15.sp,
    height: 1,
    letterSpacing: 0,
    color: AppColors.black,
  );

  static TextStyle displayLarge = TextStyle(
    fontFamily: 'FunnelDisplay',
    fontWeight: FontWeight.w500,
    fontSize: 32.sp,
    fontStyle: FontStyle.normal,
    height: 1,
    letterSpacing: 0,
  );

  static TextStyle displaySmall = TextStyle(
    fontFamily: 'FunnelDisplay',
    fontWeight: FontWeight.w500,
    fontSize: 13.sp,
    fontStyle: FontStyle.normal,
    height: 1.0,
    letterSpacing: 0,
  );

  static TextStyle titleMedium = TextStyle(
    fontFamily: 'SfPro',
    fontWeight: FontWeight.w600,
    fontSize: 17.sp,
    height: 22 / 17,
    letterSpacing: -0.41,
    color: AppColors.white,
  );

  static TextStyle titleSmall = TextStyle(
    fontFamily: 'SfPro',
    fontWeight: FontWeight.w400,
    fontSize: 13.sp,
    height: 18 / 13,
    letterSpacing: -0.08,
    color: AppColors.white,
  );
}
