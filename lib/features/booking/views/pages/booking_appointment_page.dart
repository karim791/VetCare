import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'package:vetcare/core/helpers/extension.dart';
import 'package:vetcare/core/utils/themes/app_colors.dart';
import 'package:vetcare/core/utils/themes/text_styles.dart';
import 'package:vetcare/core/views/widgets/main_button.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';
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
  int selectedServiceIndex = 0;

  DateTime selectedDate = DateUtils.dateOnly(DateTime.now());
  String? selectedTime;

  BookingServiceModel get selectedService =>
      bookingServicesItems[selectedServiceIndex];
  bool get isSuccessPage => currentStep == 3;

  void showSuccessPage() {
    _pageController.animateToPage(
      3,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void nextStep() {
    if (currentStep == 1 && selectedTime == null) {
      return;
    }

    if (currentStep < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      confirmBooking();
    }
  }

  void previousStep() {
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
    final bookingData = {
      'service': selectedService.name,
      'duration': selectedService.duration,
      'price': selectedService.price,
      'date': selectedDate.toIso8601String(),
      'time': selectedTime,
      'notes': _notesController.text.trim(),
    };

    debugPrint(bookingData.toString());
    // Temporary UI testing
    showSuccessPage();
    // TODO: Call BookingCubit to create the appointment.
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
                ChooseVisitStep(
                  selectedServiceIndex: selectedServiceIndex,
                  onServiceSelected: (index) {
                    setState(() {
                      selectedServiceIndex = index;
                    });
                  },
                ),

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

                ReviewBookingStep(
                  service: selectedService,
                  selectedDate: selectedDate,
                  selectedTime: selectedTime ?? '',
                  notesController: _notesController,
                  onEditPet: () {},
                ),

                BookingSuccessPage(
                  petName: 'Milo',
                  serviceName: selectedService.name,
                  doctorName: 'Dr. Maya Patel',
                  clinicName: 'Greenfield Veterinary',
                  appointmentDate: selectedDate,
                  appointmentTime: selectedTime ?? '',
                  onViewAppointments: () {
                    navigateToTab(3);
                  },
                  onBackToHome: () {
                    navigateToTab(0);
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
                  onPressed: currentStep == 1 && selectedTime == null
                      ? null
                      : nextStep,
                ),
              ),
            ),
    );
  }
}
