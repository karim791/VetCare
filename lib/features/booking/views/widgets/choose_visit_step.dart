import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';
import 'package:vetcare/features/booking/views/widgets/booking_progress_bar.dart';
import 'package:vetcare/features/booking/views/widgets/booking_selection_card.dart';

class ChooseVisitStep extends StatelessWidget {
  final int selectedServiceIndex;
  final ValueChanged<int> onServiceSelected;

  const ChooseVisitStep({
    super.key,
    required this.selectedServiceIndex,
    required this.onServiceSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(18.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BookingStepHeader(
            step: 1,
            title: 'Choose your visit',
            description: 'Select a clinic and the care your pet needs.',
          ),
          verticalSpace(26.h),
          Text('Clinic', style: AppTextStyles.font18DarkGreenSemiBold),
          verticalSpace(12.h),

          //TODO: add the selectedIndex for clinics in the booking page and make list of clinics here like services items
          const BookingSelectionCard(
            title: 'Greenfield Veterinary',
            subtitle: '1.2 km · Open today',
            imagePath: 'assets/images/clinic.jpg',
            isSelected: true,
          ),
          verticalSpace(26.h),
          Text('Service', style: AppTextStyles.font18DarkGreenSemiBold),
          verticalSpace(12.h),

          ...List.generate(bookingServicesItems.length, (index) {
            final service = bookingServicesItems[index];
            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: BookingSelectionCard(
                title: service.name,
                subtitle:
                    '${service.duration} min · from \$${service.price.toStringAsFixed(0)}',
                icon: service.icon,
                isSelected: selectedServiceIndex == index,
                onTap: () => onServiceSelected(index),
              ),
            );
          }),
        ],
      ),
    );
  }
}
