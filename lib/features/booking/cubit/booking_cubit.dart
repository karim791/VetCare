import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vetcare/core/models/appointment_slot_model.dart';
import 'package:vetcare/core/services/api_result.dart';
import 'package:vetcare/features/booking/cubit/booking_state.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';
import 'package:vetcare/features/booking/services/booking_services.dart';

class BookingCubit extends Cubit<BookingState> {
  final BookingServices _bookingServices;

  BookingCubit(this._bookingServices) : super(const BookingState());

  int _servicesRequestId = 0;
  int _slotsRequestId = 0;

  Future<void> fetchClinics() async {
    if (isClosed || state.clinicsLoading) return;
    emit(state.copyWith(clinicsLoading: true, clinicsError: null));

    final result = await _bookingServices.fetchClinics();

    if (isClosed) return;

    result.when(
      success: (clinics) {
        emit(
          state.copyWith(
            clinics: clinics,
            clinicsLoading: false,
            clinicsError: null,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(clinicsLoading: false, clinicsError: error.errorModel),
        );
      },
    );
  }

  Future<void> selectClinic(String clinicId) async {
    if (isClosed) return;

    final requestId = ++_servicesRequestId;
    _slotsRequestId++;

    emit(
      state.copyWith(
        selectedClinicId: clinicId,
        selectedService: null,
        services: [],
        servicesLoading: true,
        servicesError: null,
        selectedDate: null,
        selectedSlot: null,
        slots: [],
        slotsLoading: false,
        slotsError: null,
      ),
    );

    final result = await _bookingServices.fetchBookingServices(clinicId);
    // Ignore results from a previously selected clinic.
    if (isClosed || requestId != _servicesRequestId) return;

    result.when(
      success: (services) {
        emit(
          state.copyWith(
            services: services,
            servicesLoading: false,
            servicesError: null,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(
            servicesLoading: false,
            servicesError: error.errorModel,
          ),
        );
      },
    );
  }

  void selectService(BookingServiceModel service) {
    if (isClosed ||
        state.servicesLoading ||
        state.selectedClinicId == null ||
        !state.services.contains(service)) {
      return;
    }

    emit(state.copyWith(selectedService: service));
  }

  Future<void> retryServices() async {
    final clinicId = state.selectedClinicId;

    if (clinicId == null || state.servicesLoading) return;

    await selectClinic(clinicId);
  }

  Future<void> selectDate(DateTime selectedDate) async {
    final clinicId = state.selectedClinicId;

    if (isClosed || clinicId == null) return;

    final requestId = ++_slotsRequestId;

    emit(
      state.copyWith(
        selectedDate: selectedDate,
        selectedSlot: null,
        slots: [],
        slotsLoading: true,
        slotsError: null,
      ),
    );

    final result = await _bookingServices.fetchAppointmentSlots(
      selectedDate: selectedDate,
      clinicId: clinicId,
    );
    debugPrint('selected data: ${selectedDate.toIso8601String()}, clinicId: $clinicId');
    // Ignore an older response if the user changes the day or clinic.
    if (isClosed ||
        requestId != _slotsRequestId ||
        state.selectedClinicId != clinicId) {
      return;
    }

    result.when(
      success: (slots) {
        debugPrint('slots length: ${slots.length}');
        emit(
          state.copyWith(slots: slots, slotsLoading: false, slotsError: null),
        );
      },
      failure: (error) {
        emit(state.copyWith(slotsLoading: false, slotsError: error.errorModel));
      },
    );
  }

  void selectSlot(AppointmentSlotModel slot) {
    if (isClosed || state.slotsLoading || !state.slots.contains(slot)) {
      return;
    }

    emit(state.copyWith(selectedSlot: slot));
  }
}
