import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vetcare/core/services/api_result.dart';
import 'package:vetcare/features/booking/cubit/booking_state.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';
import 'package:vetcare/features/booking/services/booking_services.dart';

class BookingCubit extends Cubit<BookingState> {
  final BookingServices _bookingServices;

  BookingCubit(this._bookingServices) : super(const BookingState());

  int _servicesRequestId = 0;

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

    emit(
      state.copyWith(
        selectedClinicId: clinicId,
        selectedService: null,
        services: [],
        servicesLoading: true,
        servicesError: null,
      ),
    );

    final result = await _bookingServices.fetchBookingServices(clinicId);
    // Ignore results from a previously selected clinic.
    if (isClosed || requestId != _servicesRequestId) return;

    result.when(
      success: (services) {
    debugPrint('services length: ${services.length}');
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
}

// class BookingCubit extends Cubit<BookingState> {
//   final BookingServices _bookingServices;
//   BookingCubit(this._bookingServices) : super(BookingState.initial());

//   Future<void> fetchBookingClinicsAndServices() async {
//     emit(BookingState.clinicsServicesLoading());
//     final clinicList = await _bookingServices.fetchClinics();
//     clinicList.when(
//       success: (clinics) async {
//         for (var clinic in clinics) {
//           final clinicServices = await _bookingServices.fetchBookingServices(
//             clinic.id,
//           );
//           clinicServices.when(
//             success: (services) {
//               emit(BookingState.clinicsServicesLoaded(clinics, services));
//             },
//             failure: (error) =>
//                 emit(BookingState.clinicsServicesFailure(error)),
//           );
//         }
//       },
//       failure: (error) => emit(BookingState.clinicsServicesFailure(error)),
//     );
//   }
// }
