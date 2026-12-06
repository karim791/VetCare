import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';
import 'package:vetcare/features/booking/views/widgets/booking_progress_bar.dart';
import 'package:vetcare/features/booking/views/widgets/booking_summary_item.dart';

import '../../../../core/utils/themes/app_colors.dart';

class ReviewBookingStep extends StatelessWidget {
  final BookingServiceModel service;
  final DateTime selectedDate;
  final String clinicName;
  final String selectedTime;
  final String petName;
  final String petAge;
  final String petSpecies;
  final String petImage;
  final String doctorName;
  final TextEditingController notesController;
  final VoidCallback? onEditPet;

  const ReviewBookingStep({
    super.key,
    required this.service,
    required this.selectedDate,
    required this.selectedTime,
    required this.clinicName,
    required this.notesController,
    required this.petName,
    required this.petImage,
    required this.petAge,
    required this.petSpecies,
    required this.doctorName,
    this.onEditPet,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('EEEE, MMMM d').format(selectedDate);
    //  List<IconData> icons=[Icons.medical_services_outlined,Icons.verified_user_outlined,Icons.pets_outlined,Icons.help_outline,];

    return SingleChildScrollView(
      padding: EdgeInsets.all(18.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BookingStepHeader(
            step: 3,
            title: 'Review & confirm',
            description: 'Please check the visit details below.',
          ),

          verticalSpace(22.h),

          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppColors.bookingBorder),
            ),
            child: Column(
              children: [
                _buildPetInformation(),

                const Divider(height: 1, color: AppColors.bookingBorder),

                BookingSummaryItem(
                  icon: Icons.calendar_today_outlined,
                  title: formattedDate,
                  subtitle: selectedTime,
                ),

                const Divider(height: 1, color: AppColors.bookingBorder),

                BookingSummaryItem(
                  icon: Icons.help_outline,
                  title: service.name,
                  subtitle: '${service.duration} minutes',
                ),

                const Divider(height: 1, color: AppColors.bookingBorder),

                BookingSummaryItem(
                  icon: Icons.local_hospital_outlined,
                  title: clinicName,
                  subtitle: doctorName,
                ),
              ],
            ),
          ),

          verticalSpace(18.h),

          Row(
            children: [
              Expanded(
                child: Text(
                  'Notes for the veterinarian',
                  style: AppTextStyles.font12DarkGreenSemiBold,
                ),
              ),
              Text('Optional', style: AppTextStyles.font12GreyRegular),
            ],
          ),

          verticalSpace(10.h),

          TextFormField(
            controller: notesController,
            maxLines: 3,
            style: AppTextStyles.font14DarkGreenMedium,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: 'Anything $doctorName should know?',
              hintStyle: AppTextStyles.font12GreyRegular,
              contentPadding: EdgeInsets.all(14.r),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: const BorderSide(color: AppColors.bookingBorder),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: const BorderSide(color: AppColors.deepGreen),
              ),
            ),
          ),

          verticalSpace(24.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Estimated total',
                style: AppTextStyles.font14DarkGreenMedium,
              ),

              Text(
                '\$${service.price.toStringAsFixed(2)}',
                style: AppTextStyles.font14DarkGreenMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPetInformation() {
    return Container(
      padding: EdgeInsets.all(14.r),
      color: AppColors.softMint,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: CachedNetworkImage(
              imageUrl: petImage,
              width: 52.w,
              height: 52.w,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) {
                return SizedBox(
                  width: 52.w,
                  height: 52.w,
                  child: const Icon(Icons.pets, color: AppColors.deepGreen),
                );
              },
            ),
          ),

          horizontalSpace(10.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'APPOINTMENT FOR',
                  style: AppTextStyles.font8DeepGreenBold,
                ),

                verticalSpace(5.h),

                Text(petName, style: AppTextStyles.font15DarkGreenSemiBold),

                verticalSpace(4.h),

                Text(
                  '$petSpecies . $petAge',
                  style: TextStyle(fontSize: 10.sp, color: AppColors.lightGrey),
                ),
              ],
            ),
          ),

          TextButton(
            onPressed: onEditPet,
            child: Text('Edit', style: AppTextStyles.font12DeepGreenBold),
          ),
        ],
      ),
    );
  }
}
