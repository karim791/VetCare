import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/features/visits/views/widgets/appointment_card.dart';
import 'package:vetcare/features/visits/views/widgets/empty_appointment_widget.dart';

class CompletedTabBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final appointments = [];
    if (appointments.isEmpty) {
      return EmptyAppointmentsWidget(
        icon: Icons.check_rounded,
        title: 'No completed visits',
        description: 'Your appointment history will appear here.',
        onPressed: () {
          // Navigate to booking page
        },
      );
    }

    return ListView.separated(
      itemCount: appointments.length,
      separatorBuilder: (context, index) => SizedBox(height: 8.h),
      itemBuilder: (context, index) {
        return AppointmentCard(
            day: '12',
            month: 'OCT',
            title: 'Annual wellness check',
            status: 'confirmed',
            time: '10:30',
            duration: '30 min',
            doctorName: 'doctorName',
            clinicName: 'clinicName',
            doctorImage: '',
            onViewDetails: () {},
            onGetDirections: () {},
          );
      },
    );
  }
}
