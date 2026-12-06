import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/utils/router/app_routes.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';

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
             Navigator.of(
                    context,
                    rootNavigator: true,
                  ).pushNamed(AppRoutes.bookingPage);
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
