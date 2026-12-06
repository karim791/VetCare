import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:vetcare/core/helpers/extension.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/core/views/widgets/main_button.dart';
import 'package:vetcare/features/booking/cubit/booking_cubit.dart';
import 'package:vetcare/features/booking/cubit/booking_state.dart';
import 'package:vetcare/features/booking/views/widgets/booking_success_page.dart';
import 'package:vetcare/features/booking/views/widgets/booking_progress_bar.dart';
import 'package:vetcare/features/booking/views/widgets/choose_visit_step.dart';
import 'package:vetcare/features/booking/views/widgets/date_time_step.dart';
import 'package:vetcare/features/booking/views/widgets/review_booking_step.dart';

import '../../../../core/di/dependency_injection.dart';

class BookAppointmentPage extends StatefulWidget {
  const BookAppointmentPage({super.key});

  @override
  State<BookAppointmentPage> createState() => _BookAppointmentPageState();
}

class _BookAppointmentPageState extends State<BookAppointmentPage> {
  final PageController _pageController = PageController();
  final TextEditingController _notesController = TextEditingController();

  int currentStep = 0;

  late DateTime selectedDate;
  String? selectedTime;

  bool get isSuccessPage => currentStep == 3;

  void showSuccessPage() {
    _pageController.animateToPage(
      3,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  bool canContinue(BookingState state) {
    final visitSelected =
        state.selectedPetId != null &&
        !state.petsLoading &&
        state.petsError == null &&
        state.selectedClinicId != null &&
        state.selectedService != null &&
        !state.clinicsLoading &&
        !state.servicesLoading &&
        state.clinicsError == null &&
        state.servicesError == null;

    final slotSelected =
        state.selectedSlot != null &&
        !state.slotsLoading &&
        state.slotsError == null;

    switch (currentStep) {
      case 0:
        return visitSelected;

      case 1:
      case 2:
        return visitSelected &&
            slotSelected &&
            !state.doctorLoading &&
            state.doctorError == null &&
            state.selectedDoctor != null;

      default:
        return false;
    }
  }

  void nextStep() {
    final cubit = context.read<BookingCubit>();

    if (!canContinue(cubit.state)) return;

    if (currentStep == 0) {
      // Fetch the initially displayed day when entering this step.
      if (cubit.state.selectedDate == null) {
        cubit.selectDate(selectedDate);
      }
    }

    if (currentStep < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else if (currentStep == 2) {
      confirmBooking();
    }
  }

  void previousStep() {
    if (context.read<BookingCubit>().state.bookingLoading) return;
    if (isSuccessPage) return;

    if (currentStep > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.maybePop(context);
    }
  }

  Future<void> confirmBooking() async {
    final cubit = context.read<BookingCubit>();

    if (!canContinue(cubit.state) ||
        cubit.state.bookingLoading ||
        cubit.state.bookingConfirmed) {
      return;
    }

    final success = await cubit.confirmBooking(notes: _notesController.text);

    if (!mounted) return;

    if (success) {
      showSuccessPage();
      return;
    }

    final error = cubit.state.bookingError;

    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error.message)));
    }
  }

  void navigateToTab(int index) {
    final tabController = getIt<PersistentTabController>();
    context.pop();
    tabController.jumpToTab(index);
  }

  @override
  void initState() {
    super.initState();
    final saudiNow = DateTime.now().toUtc().add(const Duration(hours: 3));

    selectedDate = DateTime(saudiNow.year, saudiNow.month, saudiNow.day);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isSuccessPage
          ? null
          : AppBar(
              backgroundColor: AppColors.background,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
              leading: IconButton(
                onPressed: previousStep,
                icon: const Icon(Icons.arrow_back),
              ),
              title: const Text('Book appointment'),
            ),
      body: Column(
        children: [
          if (!isSuccessPage) BookingProgressBar(currentStep: currentStep),
          Expanded(
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: (index) {
                setState(() {
                  currentStep = index;
                });
              },
              children: [
                const ChooseVisitStep(),

                BlocBuilder<BookingCubit, BookingState>(
                  builder: (context, state) {
                    final cubit = context.read<BookingCubit>();
                    final slots = state.slots;
                    return DateTimeStep(
                      key: ValueKey(state.selectedClinicId),
                      selectedDate: state.selectedDate ?? selectedDate,
                      slots: slots,
                      selectedSlotId: state.selectedSlot?.id,
                      isLoading: state.slotsLoading,
                      errorMessage: state.slotsError?.message,

                      onDateSelected: (date) {
                        selectedDate = date;
                        cubit.selectDate(date);
                      },

                      onSlotSelected: (slot) {
                        cubit.selectSlot(slot);
                      },

                      onRetry: () {
                        cubit.selectDate(state.selectedDate ?? selectedDate);
                      },
                    );
                  },
                ),

                // STEP 3
                BlocBuilder<BookingCubit, BookingState>(
                  buildWhen: (previous, current) {
                    return previous.selectedService !=
                            current.selectedService ||
                        previous.selectedClinicId != current.selectedClinicId ||
                        previous.clinics != current.clinics;
                  },

                  builder: (context, state) {
                    final service = state.selectedService;
                    final slot = state.selectedSlot;
                    final clinic = state.clinics
                        .where((clinic) => clinic.id == state.selectedClinicId)
                        .firstOrNull;
                    final pet = state.pets
                        .where((pet) => pet.id == state.selectedPetId)
                        .firstOrNull;
                    if (service == null || clinic == null || slot == null) {
                      return const Center(
                        child: Text(
                          'Please select a clinic, service, and appointment time.',
                        ),
                      );
                    }
                    // Match the Saudi time zone used in the booking calendar.
                    final appointmentDate = slot.startsAt.toUtc().add(
                      const Duration(hours: 3),
                    );
                    final appointmentTime = DateFormat(
                      'h:mm a',
                      'en',
                    ).format(appointmentDate);
                    final doctor = state.selectedDoctor;
                    return ReviewBookingStep(
                      service: service,
                      clinicName: clinic.name,
                      selectedDate: appointmentDate,
                      selectedTime: appointmentTime,
                      notesController: _notesController,
                      petName: pet!.name,
                      petSpecies: pet.breed ?? 'Not Provided',
                      petAge:
                          '${pet.age} ${pet.age == '1' ? 'year' : 'years'} old',
                      petImage: pet.image ?? '',
                      doctorName: doctor?.name ?? 'Clinic\'s Doctor',
                    );
                  },
                ),

                BlocBuilder<BookingCubit, BookingState>(
                  builder: (context, state) {
                    final clinic = state.clinics
                        .where((clinic) => clinic.id == state.selectedClinicId)
                        .firstOrNull;
                    final pet = state.pets
                        .where((pet) => pet.id == state.selectedPetId)
                        .firstOrNull;
                    final doctor = state.selectedDoctor;
                    return BookingSuccessPage(
                      petName: pet!.name,
                      serviceName: state.selectedService?.name ?? '',
                      doctorName: doctor?.name ?? 'Clinic\'s Doctor',
                      clinicName: clinic?.name ?? '',
                      appointmentDate: selectedDate,
                      appointmentTime: selectedTime ?? '',

                      onViewAppointments: () {
                        navigateToTab(3);
                      },

                      onBackToHome: () {
                        navigateToTab(0);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isSuccessPage
          ? null
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(18.w, 12.h, 18.w, 14.h),
                child: BlocBuilder<BookingCubit, BookingState>(
                  builder: (context, state) {
                    final enabled =
                        canContinue(state) &&
                        !state.bookingLoading &&
                        !state.bookingConfirmed;

                    return MainButton(
                      buttonText: state.bookingLoading
                          ? 'Confirming...'
                          : currentStep == 2
                          ? 'Confirm booking'
                          : 'Continue',
                      textStyle: AppTextStyles.font16WhiteSemiBold,
                      backgroundColor: enabled
                          ? AppColors.deepGreen
                          : AppColors.lightGreen,
                      onPressed: enabled ? nextStep : null,
                    );
                  },
                ),
              ),
            ),
    );
  }
}
