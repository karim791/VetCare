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
  //for me => using one state and use the parameters to controll the loading, success and error

  int _servicesRequestId = 0;
  int _slotsRequestId = 0;
  int _doctorRequestId = 0;

  /// ========================================================================================================================
  /// Pets Selection
  /// ========================================================================================================================
  Future<void> fetchpets() async {
    if (isClosed || state.petsLoading) return;

    emit(state.copyWith(petsLoading: true, petsError: null));

    final result = await _bookingServices.fetchpets();

    if (isClosed) return;

    result.when(
      success: (pets) {
        final selectedPetExists = pets.any(
          (pet) => pet.id == state.selectedPetId,
        );

        emit(
          state.copyWith(
            pets: pets,
            petsLoading: false,
            petsError: null,
            selectedPetId: selectedPetExists ? state.selectedPetId : null,
          ),
        );
      },
      failure: (error) {
        emit(state.copyWith(petsLoading: false, petsError: error.errorModel));
      },
    );
  }

  void selectPet(String petId) {
    if (isClosed || state.petsLoading) return;

    final petExists = state.pets.any((pet) => pet.id == petId);

    if (!petExists) return;

    emit(state.copyWith(selectedPetId: petId));
  }

  /// =========================================================================================================================
  ///  Clinics Selection
  /// =========================================================================================================================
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
        selectedDoctor: null,
        doctorLoading: false,
        doctorError: null,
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

  /// =========================================================================================================================
  ///  Service Selection
  /// =========================================================================================================================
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

  /// =========================================================================================================================
  ///  Date Selection
  /// =========================================================================================================================

  Future<void> selectDate(DateTime selectedDate) async {
    final clinicId = state.selectedClinicId;

    if (isClosed || clinicId == null) return;

    final requestId = ++_slotsRequestId;

    emit(
      state.copyWith(
        selectedDate: selectedDate,
        slots: [],
        slotsLoading: true,
        slotsError: null,
        selectedSlot: null,
        selectedDoctor: null,
        doctorLoading: false,
        doctorError: null,
      ),
    );

    final result = await _bookingServices.fetchAppointmentSlots(
      selectedDate: selectedDate,
      clinicId: clinicId,
    );
    debugPrint(
      'selected data: ${selectedDate.toIso8601String()}, clinicId: $clinicId',
    );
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

  /// =========================================================================================================================
  ///  Slot Selection
  /// =========================================================================================================================
  Future<void> selectSlot(AppointmentSlotModel slot) async {
    if (isClosed || state.slotsLoading || !state.slots.contains(slot)) {
      return;
    }

    // Invalidate any previous doctor request.
    _doctorRequestId++;

    emit(
      state.copyWith(
        selectedSlot: slot,
        selectedDoctor: null,
        doctorLoading: false,
        doctorError: null,
      ),
    );

    final doctorId = slot.doctorId;

    await fetchdoctorbyId(doctorId);
  }

  /// =========================================================================================================================
  ///  Doctor info
  /// =========================================================================================================================

  Future<void> fetchdoctorbyId(String doctorId) async {
    if (isClosed) return;

    final slot = state.selectedSlot;

    if (slot == null || slot.doctorId != doctorId) return;

    final requestId = ++_doctorRequestId;

    emit(
      state.copyWith(
        selectedDoctor: null,
        doctorLoading: true,
        doctorError: null,
      ),
    );

    final result = await _bookingServices.fetchdoctorbyId(doctorId);

    if (isClosed ||
        requestId != _doctorRequestId ||
        state.selectedSlot?.id != slot.id) {
      return;
    }

    result.when(
      success: (doctor) {
        emit(
          state.copyWith(
            selectedDoctor: doctor,
            doctorLoading: false,
            doctorError: null,
          ),
        );
      },
      failure: (error) {
        emit(
          state.copyWith(doctorLoading: false, doctorError: error.errorModel),
        );
      },
    );
  }

 /// =========================================================================================================================
  ///  Confirm Booking
  /// =========================================================================================================================
  Future<bool> confirmBooking({
  required String notes,
}) async {
  if (isClosed ||
      state.bookingLoading ||
      state.bookingConfirmed) {
    return false;
  }

  final petId = state.selectedPetId;
  final slot = state.selectedSlot;
  final service = state.selectedService;

  if (petId == null || slot == null || service == null) {
    return false;
  }

  // The current appointments table stores the visit description in reason.
  final trimmedNotes = notes.trim();
  final reason = trimmedNotes.isEmpty
      ? service.name
      : '${service.name}\n$trimmedNotes';

  emit(state.copyWith(
    bookingLoading: true,
    bookingError: null,
  ));

  final result = await _bookingServices.confirmBooking(
    petId: petId,
    slotId: slot.id,
    reason: reason,
  );

  if (isClosed) return false;

  return result.when(
    success: (_) {
      emit(state.copyWith(
        bookingLoading: false,
        bookingConfirmed: true,
        bookingError: null,
      ));

      return true;
    },
    failure: (error) {
      emit(state.copyWith(
        bookingLoading: false,
        bookingError: error.errorModel,
      ));

      return false;
    },
  );
}
}
