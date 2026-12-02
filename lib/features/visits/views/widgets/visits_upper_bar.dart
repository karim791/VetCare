import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/features/booking/views/pages/booking_appointment_page.dart';

import '../../../../core/utils/themes/text_styles.dart';

class VisitsUpperBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Appointments', style: AppTextStyles.font22DarkGreenBold),
        GestureDetector(
          onTap: () {
            pushScreenWithoutNavBar(context, const BookAppointmentPage());
          },
          child: SizedBox(
            height: 50.h,
            width: 50.w,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                shape: BoxShape.rectangle,
                color: AppColors.deepGreen,
              ),
              child: Icon(Icons.add, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }
}
