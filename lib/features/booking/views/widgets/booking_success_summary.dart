
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class BookingSuccessSummary extends StatelessWidget {
  final DateTime appointmentDate;
  final String appointmentTime;
  final String clinicName;

  const BookingSuccessSummary({
    super.key,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.clinicName,
  });

  @override
  Widget build(BuildContext context) {
    final day = DateFormat('d').format(appointmentDate);

    final month = DateFormat('MMM')
        .format(appointmentDate)
        .toUpperCase();

    final formattedDate = DateFormat('EEEE, MMMM d')
        .format(appointmentDate);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(13.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: const Color(0xFFDFEAE8),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 54.w,
            height: 64.h,
            decoration: BoxDecoration(
              color: const Color(0xFFD9F0EC),
              borderRadius: BorderRadius.circular(15.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  day,
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF075457),
                  ),
                ),

                SizedBox(height: 3.h),

                Text(
                  month,
                  style: TextStyle(
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    color: const Color(0xFF507E7D),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formattedDate,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF153D3F),
                  ),
                ),

                SizedBox(height: 6.h),

                Text(
                  '$appointmentTime · $clinicName',
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: const Color(0xFF819798),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
