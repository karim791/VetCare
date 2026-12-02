
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';

class BookingSummaryItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const BookingSummaryItem({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 15.w,
        vertical: 12.h,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.deepGreen,
            size: 22.sp,
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.font12DarkGreenSemiBold
                ),

                SizedBox(height: 5.h),

                Text(
                  subtitle,
                  style: AppTextStyles.font12GreyRegular
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
