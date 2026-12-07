import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:vetcare/features/visits/cubit/visits_cubit.dart';
import 'package:vetcare/features/visits/views/widgets/appointment_card.dart';
import 'package:vetcare/features/visits/views/widgets/empty_appointment_widget.dart';

import '../../../../../core/services/api_result.dart';
import '../../../../../core/utils/themes/app_colors.dart';
import '../../../cubit/visits_state.dart';

class ConfirmedTabBar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VisitsCubit, VisitsState>(
      buildWhen: (previous, current) =>
          current is VisitsLoading ||
          current is VisitsLoaded ||
          current is VisitsFailure,
      builder: (context, state) {
        return state.whenOrNull(
              loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.deepGreen),
              ),
              loaded: (appointments) {
                if (appointments == null || appointments.isEmpty) {
                  return EmptyAppointmentsWidget(
                    icon: Icons.check_rounded,
                    title: 'No confirmed visits yet',
                    description: 'Your appointment history will appear here.',
                    onPressed: () {
                      // Navigate to booking page
                    },
                  );
                } else {
                  return RefreshIndicator(
                    onRefresh: () async {
                      await context.read<VisitsCubit>().fetchAppointmentsList(
                        status: 'confirmed',
                      );
                    },
                    child: ListView.separated(
                      itemCount: appointments.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final appointment = appointments[index];
                        final time = DateFormat('hh:mm')
                            .format(appointment.startsAt ?? DateTime.now());
                        final String day = DateFormat('d')
                            .format(appointment.startsAt ?? DateTime.now());
                        final String month = DateFormat('MMM', 'en')
                            .format(appointment.startsAt ?? DateTime.now())
                            .toUpperCase();
                        final status = appointment.status.name;
                        return AppointmentCard(
                          day: day,
                          month: month,
                          title: appointment.reason ?? 'Regular Visit',
                          status: status,
                          time: time,
                          duration: '30 min',
                          doctorName: appointment.doctorName ?? 'Doctor Name',
                          clinicName: appointment.clinicName ?? 'Clinic Name',
                          doctorImage: '',
                          onViewDetails: () {},
                          cancelButton: () async {
                            final result = await context
                                .read<VisitsCubit>()
                                .cancelAppointment(appointment.id);

                            if (!context.mounted) return;

                            result.when(
                              success: (_) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Appointment cancelled successfully.',
                                    ),
                                  ),
                                );
                              },
                              failure: (error) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(error.message)),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  );
                }
              },
              failure: (error) => Center(child: Text(error.message)),
            ) ??
            const SizedBox.shrink();
      },
    );
  }
}
