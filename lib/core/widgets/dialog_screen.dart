import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';

class DialogScreen extends StatelessWidget {
  const DialogScreen({
    this.title,
    this.content,
    required this.onTap,
    super.key,
  });
  final String? title;
  final String? content;
  final ValueChanged<bool> onTap;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(14.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(14.r),
          ),
          backgroundColor: AppColors.nero,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Padding(
            padding: EdgeInsets.only(top: 16.h),
            child: SizedBox(
              width: 270.w,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(0.w, 16, 9.w, 0.h),
                    child: Text(
                      title ??
                          '“Points In Time Tracker” Would Like to Send You Notifications',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 16.h),
                    child: Text(
                      content ??
                          'Notifications can include alerts, sounds, and icons. You can customize them in Settings.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  Divider(height: 0.5.h, color: Color(0xFF3C3C43)),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            onTap.call(title != null);
                            Get.back();
                          },

                          child: Center(
                            child: Text(
                              title != null ? 'Yes' : "Don't allow",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: title != null
                                        ? AppColors.red
                                        : AppColors.blue,
                                    fontWeight: title != null
                                        ? FontWeight.w500
                                        : FontWeight.w400,
                                  ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        color: Color(0xff3C3C43),
                        height: 50.h,
                        width: 0.5.w,
                      ),

                      Expanded(
                        child: InkWell(
                          onTap: () {
                            onTap.call(title == null);
                            Get.back();
                          },
                          child: Center(
                            child: Text(
                              title != null ? 'No' : 'OK',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: AppColors.blue,
                                    fontWeight: title != null
                                        ? FontWeight.w500
                                        : FontWeight.w400,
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
        ),
      ),
    );
  }
}
