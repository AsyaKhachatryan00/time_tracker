import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.data,
    this.onTap,
    this.isLight = false,
    this.height,
    this.textColor,
    this.width,
    this.color,
    this.child,
    this.style,
    this.boxShadow,
    this.blur,
  });

  final String? data;
  final void Function()? onTap;
  final bool isLight;
  final double? height;
  final double? width;
  final Color? textColor;
  final Color? color;
  final Widget? child;
  final TextStyle? style;
  final List<BoxShadow>? boxShadow;
  final double? blur;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur ?? 10, sigmaY: blur ?? 10),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: width ?? 343.w,
            height: height ?? 48.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color ?? AppColors.primary,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: data != null
                ? Text(
                    data!,
                    textAlign: TextAlign.center,
                    style:
                        style ??
                        Theme.of(
                          context,
                        ).textTheme.headlineSmall?.copyWith(color: textColor),
                  )
                : child,
          ),
        ),
      ),
    );
  }
}
