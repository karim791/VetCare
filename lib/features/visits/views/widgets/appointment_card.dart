import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';

class AppointmentCard extends StatelessWidget {
  final String day;
  final String month;
  final String title;
  final String status;
  final String time;
  final String duration;
  final String doctorName;
  final String clinicName;
  final String doctorImage;

  final VoidCallback onViewDetails;
  final VoidCallback? getAddress;
  final VoidCallback? cancelButton;
  final VoidCallback? onMorePressed;

  const AppointmentCard({
    super.key,
    required this.day,
    required this.month,
    required this.title,
    required this.status,
    required this.time,
    required this.duration,
    required this.doctorName,
    required this.clinicName,
    required this.doctorImage,
    required this.onViewDetails,
    this.getAddress,
    this.cancelButton,
    this.onMorePressed,
  });

  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return AppColors.deepGreen;
      case 'completed':
        return AppColors.lightGrey;
      case 'cancelled':
        return AppColors.lightRed;
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22.r),
        border: Border.all(color: const Color(0xFFE1EBE9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF157B7B).withValues(alpha: 0.05),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildAppointmentHeader(),
          SizedBox(height: 16.h),
          _buildDoctorInfo(),
          SizedBox(height: 14.h),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildAppointmentHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDateContainer(),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildStatusBadge(),
                  const Spacer(),
                  GestureDetector(
                    onTap: onMorePressed,
                    child: Icon(
                      Icons.more_horiz,
                      color: AppColors.deepGreen,
                      size: 24.sp,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(title, style: AppTextStyles.font14DarkGreenMedium),
              SizedBox(height: 6.h),
              Row(
                children: [
                  Icon(
                    Icons.access_time_rounded,
                    size: 14.sp,
                    color: AppColors.lightGrey,
                  ),
                  SizedBox(width: 5.w),
                  Expanded(
                    child: Text(
                      '$time · $duration',
                      style: AppTextStyles.font12GreyRegular,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDateContainer() {
    return Container(
      width: 58.w,
      height: 68.h,
      decoration: BoxDecoration(
        color: AppColors.lightGreen,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day, style: AppTextStyles.font22DeepGreenBold),
          Text(
            month.toUpperCase(),
            style: AppTextStyles.font18DarkGreenSemiBold,
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.w,
            height: 6.w,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 5.w),
          Text(status, style: AppTextStyles.font12GreenRegular),
        ],
      ),
    );
  }

  Widget _buildDoctorInfo() {
    return Container(
      padding: EdgeInsets.all(10.r),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8F7),
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.r),
            child: CachedNetworkImage(
              imageUrl: doctorImage,
              width: 38.w,
              height: 38.w,
              fit: BoxFit.cover,
              errorWidget: (context, error, stackTrace) {
                return Container(
                  width: 38.w,
                  height: 38.w,
                  color: const Color(0xFFD9F0EC),
                  child: const Icon(Icons.person, color: AppColors.deepGreen),
                );
              },
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doctorName, style: AppTextStyles.font14DeepGreenBold),
                SizedBox(height: 4.h),
                Text(clinicName, style: AppTextStyles.font12GreyRegular),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 44.h,
            child: OutlinedButton(
              // TODO : edit when build appointment_details page
              onPressed: onViewDetails,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.deepGreen,
                side: const BorderSide(color: Color(0xFFB5DAD6)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Text(
                'View details',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: SizedBox(
            height: 44.h,
            child: ElevatedButton(
              // TODO : edit when build get_address page
              onPressed: cancelButton ?? getAddress,
              style: ElevatedButton.styleFrom(
                backgroundColor: cancelButton != null
                    ? AppColors.lightRed
                    : AppColors.deepGreen,
                foregroundColor: Colors.white,
                elevation: 2,
                shadowColor: AppColors.deepGreen.withValues(alpha: 0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Text(
                cancelButton != null ? 'Cancel Appointment' : 'Get Address',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
