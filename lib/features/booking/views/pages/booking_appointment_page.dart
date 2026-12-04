import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

  DateTime selectedDate = DateUtils.dateOnly(DateTime.now());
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
    switch (currentStep) {
      case 0:
        return state.selectedClinicId != null &&
            state.selectedService != null &&
            !state.clinicsLoading &&
            !state.servicesLoading &&
            state.clinicsError == null &&
            state.servicesError == null;

      case 1:
        return selectedTime != null;

      case 2:
        return state.selectedClinicId != null &&
            state.selectedService != null &&
            selectedTime != null &&
            !state.servicesLoading;

      default:
        return false;
    }
  }

   void nextStep() {
    final state = context.read<BookingCubit>().state;

    if (!canContinue(state)) return;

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

  void confirmBooking() {
    final state = context.read<BookingCubit>().state;

    if (!canContinue(state)) return;

    final bookingData = {
      'clinic_id': state.selectedClinicId,
      'service': state.selectedService?.name,
      'date': selectedDate.toIso8601String(),
      'time': selectedTime,
      'notes': _notesController.text.trim(),
    };

    debugPrint(bookingData.toString());

    // TODO: Call BookingCubit.confirmBooking().
    // Call showSuccessPage() only after backend success.
  }

  void navigateToTab(int index) {
    final tabController = getIt<PersistentTabController>();
    context.pop();
    tabController.jumpToTab(index);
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


                DateTimeStep(
                    selectedDate: selectedDate,
                    selectedTime: selectedTime,

                    onDateSelected: (date) {
                      setState(() {
                        selectedDate = date;
                        selectedTime = null;
                      });
                    },

                    onTimeSelected: (time) {
                      setState(() {
                        selectedTime = time;
                      });
                    },
                  ),

                  // STEP 3
                  BlocBuilder<BookingCubit, BookingState>(
                    buildWhen: (previous, current) {
                      return previous.selectedService !=
                              current.selectedService ||
                          previous.selectedClinicId !=
                              current.selectedClinicId ||
                          previous.clinics != current.clinics;
                    },

                    builder: (context, state) {
                      final service = state.selectedService;

                      if (service == null) {
                        return const SizedBox.shrink();
                      }

                      final clinic = state.clinics
                          .where(
                            (clinic) =>
                                clinic.id == state.selectedClinicId,
                          )
                          .firstOrNull;

                      if (clinic == null) {
                        return const SizedBox.shrink();
                      }

                      return ReviewBookingStep(
                        service: service,
                        clinicName: clinic.name,
                        selectedDate: selectedDate,
                        selectedTime: selectedTime ?? '',
                        notesController: _notesController,
                      );
                    },
                  ),


               BlocBuilder<BookingCubit, BookingState>(
                    builder: (context, state) {
                      final clinic = state.clinics
                          .where(
                            (clinic) =>
                                clinic.id == state.selectedClinicId,
                          )
                          .firstOrNull;

                      return BookingSuccessPage(
                        petName: 'Milo',
                        serviceName:
                            state.selectedService?.name ?? '',
                            //  TODO : edit the doctor name from cubit
                        doctorName: 'Dr. Maya Patel',
                        clinicName: clinic?.name ?? '',
                        appointmentDate: selectedDate,
                        appointmentTime: selectedTime ?? '',

                        onViewAppointments: () {
                          navigateToTab(1);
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
                child: MainButton(
                  buttonText: currentStep == 2 ? 'Confirm booking' : 'Continue',
                  textStyle: AppTextStyles.font16WhiteSemiBold,
                  backgroundColor: currentStep == 1 && selectedTime == null
                      ? AppColors.lightGreen
                      : AppColors.deepGreen,
                      // TODO : Edit the continue logic to be clickable only when select service (currentStep=0)
                  onPressed: (currentStep == 1 && selectedTime == null)
                      ? null
                      : nextStep,
                ),
              ),
            ),
    );
  }
}
