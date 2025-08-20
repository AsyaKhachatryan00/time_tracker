import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:time_tracker/core/confing/constants/app_assets.dart';
import 'package:time_tracker/core/confing/theme/app_colors.dart';
import 'package:time_tracker/core/route/routes.dart';
import 'package:time_tracker/core/widgets/custom_button.dart';
import 'package:time_tracker/features/main/controller/main_controller.dart';
import 'package:time_tracker/models/calendar.dart';

class NewDate extends StatefulWidget {
  const NewDate({super.key, this.calendar});
  final Calendar? calendar;

  @override
  State<NewDate> createState() => _NewDateState();
}

class _NewDateState extends State<NewDate> {
  final FormGroup form = FormGroup({
    'title': FormControl<String>(validators: [Validators.required]),
    'date': FormControl<DateTime>(validators: [Validators.required]),
  });
  final RxBool _showCaelndar = false.obs;
  late final MainController _controller;

  DateTime focusedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<MainController>()) {
      _controller = Get.find<MainController>();
    } else {
      _controller = Get.put(MainController());
    }

    final calendar = widget.calendar;
    if (calendar != null) {
      form.control('title').value = calendar.title;
      form.control('date').value = calendar.date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text(
            'Adding a date',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontSize: 16.sp),
          ),
          elevation: 2,
          shadowColor: AppColors.black.withValues(alpha: 0.1),
          actionsPadding: EdgeInsets.only(right: 16.w),
          actions: [
            InkWell(
              onTap: () => Get.toNamed(RouteLink.settings),
              child: SvgPicture.asset(
                AppSvgs.settings,
                width: 24.w,
                height: 24.h,
              ),
            ),
          ],
        ),
        body: ReactiveForm(
          formGroup: form,
          child: Stack(
            children: [
              ReactiveFormConsumer(
                builder: (context, formGroup, child) => Positioned(
                  width: 190.w,
                  height: 209.h,
                  bottom: 61.h,
                  left: formGroup.valid
                      ? -24.w
                      : formGroup.control('title').valid ||
                            formGroup.control('date').valid
                      ? 92.w
                      : 228.w,

                  child: Image.asset(
                    AppImages.main,
                    width: 190.w,
                    height: 209.h,
                  ),
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 30.h),
                child: Column(
                  children: [
                    _decoration(
                      ReactiveTextField<String>(
                        formControlName: 'title',
                        showErrors: (control) => false,
                        style: Theme.of(context).textTheme.headlineSmall,
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          hintText: 'Title',
                          hintStyle: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: AppColors.black.withValues(alpha: 0.5),
                              ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    SizedBox(height: 16.h),
                    _decoration(
                      ReactiveTextField<DateTime>(
                        formControlName: 'date',
                        readOnly: true,
                        valueAccessor: DateTimeValueAccessor(
                          dateTimeFormat: DateFormat('dd.MM.yyyy'),
                        ),
                        onTap: (control) => _showCaelndar.value = true,
                        showErrors: (control) => false,
                        style: Theme.of(context).textTheme.headlineSmall,
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          hintText: 'Date',
                          hintStyle: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                color: AppColors.black.withValues(alpha: 0.5),
                              ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    Obx(() {
                      if (_showCaelndar.value) {
                        return Column(
                          children: [
                            SizedBox(height: 5.h),

                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: TableCalendar(
                                focusedDay: focusedDate,
                                firstDay: DateTime(2000),
                                lastDay: DateTime(2100),
                                selectedDayPredicate: (day) =>
                                    isSameDay(day, focusedDate),
                                onDaySelected: (selected, focused) {
                                  form.control('date').value = selected;

                                  focusedDate = selected;
                                  _showCaelndar.value = false;
                                },
                                calendarStyle: CalendarStyle(
                                  isTodayHighlighted: false,
                                  selectedDecoration: BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  outsideDaysVisible: false,
                                  weekendTextStyle: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  selectedTextStyle: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                  defaultTextStyle: Theme.of(context)
                                      .textTheme
                                      .displaySmall!
                                      .copyWith(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                                headerStyle: HeaderStyle(
                                  titleTextStyle: Theme.of(context)
                                      .textTheme
                                      .displayLarge!
                                      .copyWith(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                  formatButtonVisible: false,
                                  titleCentered: true,
                                  rightChevronIcon: Icon(
                                    CupertinoIcons.right_chevron,
                                    color: AppColors.black,
                                  ),
                                  leftChevronIcon: Icon(
                                    CupertinoIcons.left_chevron,
                                    color: AppColors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      return Column(
                        children: [
                          SizedBox(height: 30.h),
                          ReactiveFormConsumer(
                            builder: (context, formGroup, child) =>
                                CustomButton(
                                  data: 'Save',
                                  textColor: AppColors.black.withValues(
                                    alpha: formGroup.valid ? 1 : 0.5,
                                  ),
                                  onTap: () => formGroup.valid
                                      ? _controller.saveEntry(
                                          widget.calendar?.id,
                                          form,
                                        )
                                      : null,
                                ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _decoration(Widget child) => Container(
    height: 48.h,
    padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 14.h),
    decoration: BoxDecoration(
      color: AppColors.whiteSmoke,
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: child,
  );
}
