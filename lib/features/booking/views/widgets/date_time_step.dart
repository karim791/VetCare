import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/models/appointment_slot_model.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/features/booking/views/widgets/booking_progress_bar.dart';
import 'package:vetcare/features/booking/views/widgets/booking_time_card.dart';

import '../../../../core/utils/themes/app_colors.dart';

class DateTimeStep extends StatefulWidget {
  final DateTime selectedDate;

  final List<AppointmentSlotModel> slots;
  final String? selectedSlotId;
  final bool isLoading;
  final String? errorMessage;

  final ValueChanged<DateTime> onDateSelected;
  final ValueChanged<AppointmentSlotModel> onSlotSelected;
  final VoidCallback onRetry;

  const DateTimeStep({
    super.key,
    required this.selectedDate,
    required this.slots,
    required this.selectedSlotId,
    required this.isLoading,
    required this.errorMessage,
    required this.onDateSelected,
    required this.onSlotSelected,
    required this.onRetry,
  });

  @override
  State<DateTimeStep> createState() => _DateTimeStepState();
}

class _DateTimeStepState extends State<DateTimeStep> {
  late DateTime focusedDay;

  @override
  void initState() {
    super.initState();
    focusedDay = widget.selectedDate;
  }

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());

    return SingleChildScrollView(
      padding: EdgeInsets.all(18.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BookingStepHeader(
            step: 2,
            title: 'Pick a date & time',
            description: 'Choose an available appointment time.',
          ),

          verticalSpace(22.h),

          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppColors.bookingBorder),
            ),
            child: TableCalendar(
              firstDay: today,
              lastDay: today.add(const Duration(days: 365)),
              focusedDay: focusedDay,

              selectedDayPredicate: (day) {
                return isSameDay(day, widget.selectedDate);
              },

              onDaySelected: (selected, focused) {
                setState(() {
                  focusedDay = focused;
                });
                widget.onDateSelected(selected);
              },

              onPageChanged: (focused) {
                focusedDay = focused;
              },

              startingDayOfWeek: StartingDayOfWeek.saturday,
              calendarFormat: CalendarFormat.month,
              rowHeight: 36.h,
              daysOfWeekHeight: 24.h,

              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: AppTextStyles.font13DarkGreenSemiBold,
                leftChevronIcon: Icon(
                  Icons.chevron_left_rounded,
                  color: AppColors.deepGreen,
                  size: 18.sp,
                ),
                rightChevronIcon: Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.deepGreen,
                  size: 20.sp,
                ),
              ),

              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: AppTextStyles.font12GreyRegular,
                weekendStyle: AppTextStyles.font12GreyRegular,
              ),

              calendarStyle: CalendarStyle(
                outsideDaysVisible: false,

                defaultDecoration: const BoxDecoration(
                  shape: BoxShape.rectangle,
                ),

                weekendDecoration: const BoxDecoration(
                  shape: BoxShape.rectangle,
                ),

                outsideDecoration: const BoxDecoration(
                  shape: BoxShape.rectangle,
                ),

                disabledDecoration: const BoxDecoration(
                  shape: BoxShape.rectangle,
                ),

                defaultTextStyle: AppTextStyles.font12DarkGreenSemiBold,

                weekendTextStyle: AppTextStyles.font12DarkGreenSemiBold,

                selectedTextStyle: AppTextStyles.font12whiteSemiBold,

                todayTextStyle: AppTextStyles.font12DeepGreenBold,

                selectedDecoration: BoxDecoration(
                  color: AppColors.deepGreen,
                  borderRadius: BorderRadius.circular(12.r),
                  shape: BoxShape.rectangle,
                ),

                todayDecoration: BoxDecoration(
                  color: AppColors.bookingLight,
                  borderRadius: BorderRadius.circular(12.r),
                  shape: BoxShape.rectangle,
                ),
              ),
            ),
          ),
          verticalSpace(26.h),

          Text('Available times', style: AppTextStyles.font18DarkGreenSemiBold),

          verticalSpace(14.h),

          if (widget.isLoading)
            const Center(child: CircularProgressIndicator())
          else if (widget.errorMessage != null)
            Center(
              child: Column(
                children: [
                  Text(widget.errorMessage!, textAlign: TextAlign.center),
                  TextButton(
                    onPressed: widget.onRetry,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          else if (widget.slots.isEmpty)
            const Center(child: Text('No available times for this day.'))
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.slots.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8.h,
                crossAxisSpacing: 8.w,
                mainAxisExtent: 38.h,
              ),
              itemBuilder: (context, index) {
                final slot = widget.slots[index];

                final saudiTime = slot.startsAt.toUtc().add(
                  const Duration(hours: 3),
                );

                final time = DateFormat('h:mm a', 'en').format(saudiTime);

                return BookingTimeCard(
                  time: time,
                  isSelected: slot.id == widget.selectedSlotId,
                  onTap: () => widget.onSlotSelected(slot),
                );
              },
            ),
        ],
      ),
    );
  }
}
