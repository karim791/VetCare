import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/views/widgets/main_button.dart';

import 'package:vetcare/features/visits/views/widgets/visits_upper_bar.dart';

import '../../../../core/utils/themes/text_styles.dart';
import '../../../booking/views/pages/booking_appointment_page.dart';
import '../widgets/visits_tab_bar.dart';

class VisitsPage extends StatelessWidget {
  const VisitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          margin: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
          child: Column(
            children: [
              const VisitsUpperBar(),
              verticalSpace(20.h),
              const VisitsTabBar(),
              const Spacer(),
              MainButton(
                buttonHeight: 55.h,
    
                buttonText: '＋ Book new appointment',
                textStyle: AppTextStyles.font20WhiteSemiBold,
                onPressed: () {
                  pushScreenWithoutNavBar(context, const BookAppointmentPage());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
