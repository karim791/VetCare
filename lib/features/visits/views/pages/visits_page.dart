import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/helpers/extension.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/utils/router/app_routes.dart';
import 'package:vetcare/core/views/widgets/main_button.dart';
import 'package:vetcare/features/visits/views/widgets/visits_upper_bar.dart';

import '../../../../core/utils/themes/text_styles.dart';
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
                  Navigator.of(
                    context,
                    rootNavigator: true,
                  ).pushNamed(AppRoutes.bookingPage);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
