
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/themes/app_colors.dart';

class BookingTimeCard extends StatelessWidget {
  final String time;
  final bool isSelected;
  final VoidCallback onTap;

  const BookingTimeCard({
    super.key,
    required this.time,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.deepGreen : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(11.r),
        side: BorderSide(
          color: isSelected
              ? AppColors.deepGreen
              : const Color(0xFFB5DAD6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Text(
            time,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              color: isSelected
                  ? Colors.white
                  : AppColors.deepGreen,
            ),
          ),
        ),
      ),
    );
  }
}
