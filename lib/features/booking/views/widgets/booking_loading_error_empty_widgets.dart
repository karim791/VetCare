
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';

class BookingLoadingWidget extends StatelessWidget {
  const BookingLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 30.h),
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.deepGreen,
          strokeWidth: 2.5,
        ),
      ),
    );
  }
}


class BookingErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const BookingErrorWidget({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColors.bookingBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.error_outline,
            color: Colors.redAccent,
            size: 30.sp,
          ),

          SizedBox(height: 10.h),

          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              color: AppColors.darkGreen,
            ),
          ),

          TextButton(
            onPressed: onRetry,
            child: Text(
              'Try again',
              style: TextStyle(
                color: AppColors.deepGreen,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class BookingEmptyWidget extends StatelessWidget {
  final IconData icon;
  final String message;

  const BookingEmptyWidget({
    super.key,
    required this.icon,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColors.bookingBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: AppColors.deepGreen,
            size: 30.sp,
          ),

          SizedBox(height: 10.h),

          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.lightGrey,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}
