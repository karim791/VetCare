
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/features/booking/views/widgets/booking_success_summary.dart';


class BookingSuccessPage extends StatelessWidget {
  final String petName;
  final String serviceName;
  final String doctorName;
  final String clinicName;
  final DateTime appointmentDate;
  final String appointmentTime;

  final VoidCallback onViewAppointments;
  final VoidCallback onBackToHome;

  const BookingSuccessPage({
    super.key,
    required this.petName,
    required this.serviceName,
    required this.doctorName,
    required this.clinicName,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.onViewAppointments,
    required this.onBackToHome,
  });

  



  @override
  Widget build(BuildContext context) {
    return 
      SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: 24.w,
              vertical: 24.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSuccessIcon(),

                SizedBox(height: 20.h),

                Text(
                  'ALL SET',
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.8,
                    color: AppColors.deepGreen,
                  ),
                ),

                SizedBox(height: 16.h),

                Text(
                  'Appointment booked!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -1,
                    color: AppColors.darkGreen,
                  ),
                ),

                SizedBox(height: 14.h),

                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                  ),
                  child: Text(
                    "$petName's $serviceName is confirmed "
                    "with $doctorName.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13.sp,
                      height: 1.6,
                      color: AppColors.mutedGrey,
                    ),
                  ),
                ),

                SizedBox(height: 28.h),

                BookingSuccessSummary(
                  appointmentDate: appointmentDate,
                  appointmentTime: appointmentTime,
                  clinicName: clinicName,
                ),

                SizedBox(height: 22.h),

                _buildAppointmentsButton(),

                SizedBox(height: 8.h),

                TextButton(
                  onPressed: onBackToHome,
                  child: Text(
                    'Back to home',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.deepGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      
    );
  }

  Widget _buildSuccessIcon() {
    return SizedBox(
      width: 150.w,
      height: 120.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.bookingLight,
                  AppColors.bookingLight.withValues(alpha: 0),
                ],
              ),
            ),
          ),
          Container(
            width: 78.w,
            height: 78.w,
            decoration: BoxDecoration(
              color: AppColors.deepGreen,
              borderRadius: BorderRadius.circular(26.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepGreen.withValues(
                    alpha: 0.20,
                  ),
                  blurRadius: 35.r,
                  spreadRadius: 6.r,
                  offset: Offset(0, 12.h),
                ),
              ],
            ),
            child: Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 36.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentsButton() {
    return SizedBox(
      width: double.infinity,
      height: 52.h,
      child: ElevatedButton(
        onPressed: onViewAppointments,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.deepGreen,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: AppColors.deepGreen.withValues(
            alpha: 0.25,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.r),
          ),
        ),
        child: Text(
          'View my appointments',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
