import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vetcare/core/helpers/spacing.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/features/booking/cubit/booking_cubit.dart';
import 'package:vetcare/features/booking/cubit/booking_state.dart';
import 'package:vetcare/features/booking/views/widgets/booking_loading_error_empty_widgets.dart';
import 'package:vetcare/features/booking/views/widgets/booking_progress_bar.dart';
import 'package:vetcare/features/booking/views/widgets/booking_selection_card.dart';

class ChooseVisitStep extends StatelessWidget {
  const ChooseVisitStep({super.key});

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
          Text('Choose your pet', style: AppTextStyles.font18DarkGreenSemiBold),
          verticalSpace(12.h),
          const PetSection(),
          verticalSpace(26.h),
          Text('Clinic', style: AppTextStyles.font18DarkGreenSemiBold),
          verticalSpace(12.h),
          const ClinicsSection(),
          verticalSpace(26.h),
          Text('Service', style: AppTextStyles.font18DarkGreenSemiBold),
          verticalSpace(12.h),
          const ServicesSection(),
        ],
      ),
    );
  }
}

/// =============================================================================================================================
/// Pet Selection
/// =============================================================================================================================
class PetSection extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      builder: (context, state) {
        final cubit = context.read<BookingCubit>();
        final error = state.petsError;

        if (state.petsLoading) {
          return const BookingLoadingWidget();
        }

        if (error != null) {
          return BookingErrorWidget(
            message: 'Failed to load Pets',
            onRetry: cubit.fetchpets,
          );
        }

        if (state.pets.isEmpty) {
          return const BookingEmptyWidget(
            icon: Icons.pets_outlined,
            message: 'No Pet available',
          );
        }
        return Column(
          children: state.pets.map((pet) {
            final String petAge =
                '${pet.age} ${pet.age == '1' ? 'year' : 'years'} old';
            final isSelected = state.selectedPetId == pet.id;

            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: BookingSelectionCard(
                title: pet.name,
                subtitle: '${pet.breed}. $petAge',
                icon: Icons.pets_outlined,
                isSelected: isSelected,
                onTap: () {
                  if (!isSelected) {
                    cubit.selectPet(pet.id);
                  }
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

/// =============================================================================================================================
/// Clinics Section
/// =============================================================================================================================
class ClinicsSection extends StatelessWidget {
  const ClinicsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      buildWhen: (previous, current) {
        return previous.clinics != current.clinics ||
            previous.clinicsLoading != current.clinicsLoading ||
            previous.clinicsError != current.clinicsError ||
            previous.selectedClinicId != current.selectedClinicId;
      },

      builder: (context, state) {
        final cubit = context.read<BookingCubit>();

        if (state.clinicsLoading) {
          return const BookingLoadingWidget();
        }

        if (state.clinicsError != null) {
          return BookingErrorWidget(
            message: 'Failed to load clinics',
            onRetry: cubit.fetchClinics,
          );
        }

        if (state.clinics.isEmpty) {
          return const BookingEmptyWidget(
            icon: Icons.local_hospital_outlined,
            message: 'No clinics available',
          );
        }

        return Column(
          children: state.clinics.map((clinic) {
            final isSelected = state.selectedClinicId == clinic.id;

            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: BookingSelectionCard(
                title: clinic.name,
                subtitle: clinic.address,
                icon: Icons.local_hospital_outlined,
                isSelected: isSelected,
                onTap: () {
                  if (!isSelected) {
                    cubit.selectClinic(clinic.id);
                  }
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }
}

/// =============================================================================================================================
/// Services Section
/// =============================================================================================================================
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingCubit, BookingState>(
      buildWhen: (previous, current) {
        return previous.services != current.services ||
            previous.servicesLoading != current.servicesLoading ||
            previous.servicesError != current.servicesError ||
            previous.selectedClinicId != current.selectedClinicId ||
            previous.selectedService != current.selectedService;
      },

      builder: (context, state) {
        final cubit = context.read<BookingCubit>();

        if (state.selectedClinicId == null) {
          return const BookingEmptyWidget(
            icon: Icons.local_hospital_outlined,
            message: 'Select a clinic to view available services',
          );
        }

        if (state.servicesLoading) {
          return const BookingLoadingWidget();
        }

        if (state.servicesError != null) {
          return BookingErrorWidget(
            message: 'Failed to load services',
            onRetry: cubit.retryServices,
          );
        }

        if (state.services.isEmpty) {
          return const BookingEmptyWidget(
            icon: Icons.medical_services_outlined,
            message: 'No services available at this clinic',
          );
        }

        return Column(
          children: state.services.map((service) {
            final isSelected = state.selectedService == service;

            return Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: BookingSelectionCard(
                title: service.name,
                subtitle: '${service.duration} min · from \$${service.price}',
                icon: Icons.medical_services_outlined,
                isSelected: isSelected,
                onTap: () {
                  cubit.selectService(service);
                },
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
