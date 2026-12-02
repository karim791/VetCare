
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';

class BookingProgressBar extends StatelessWidget {
  final int currentStep;

  const BookingProgressBar({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      value: (currentStep + 1) / 3,
      minHeight: 3.h,
      backgroundColor: AppColors.softMint,
      valueColor: const AlwaysStoppedAnimation<Color>(
        AppColors.deepGreen,
      ),
    );
  }
}

class BookingStepHeader extends StatelessWidget {
  final int step;
  final String title;
  final String description;

  const BookingStepHeader({
    super.key,
    required this.step,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'STEP $step OF 3',
          style: AppTextStyles.font12DeepGreenBold
        ),

        SizedBox(height: 15.h),

        Text(
          title,
          style:AppTextStyles.font25DarkGreenSemiBold
        ),

        SizedBox(height: 10.h),

        Text(
          description,
          style: AppTextStyles.font14LightGrayRegular
        ),
      ],
    );
  }
}
