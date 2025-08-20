import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';

class ProgressItem extends StatelessWidget {
  const ProgressItem({
    super.key,
    required this.label,
    required this.start,
    required this.targetDate,
    required this.progress,
    required this.leftText,
    this.color,
  });
  final String label;
  final DateTime start;
  final DateTime targetDate;
  final double progress;
  final String leftText;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall?.copyWith(color: color),
              ),
              Text(
                leftText,
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(color: color),
              ),
            ],
          ),
          SizedBox(height: 5.h),
          Container(
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  blurRadius: 2.r,
                  color: AppColors.black.withValues(alpha: 0.25),
                  offset: const Offset(0, 2),
                ),
              ],
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: LinearProgressIndicator(
              value: progress,
              borderRadius: BorderRadius.circular(10.r),
              minHeight: 20.h,
              backgroundColor: AppColors.whiteSmoke,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
