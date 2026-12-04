import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vetcare/core/models/clinic_model.dart';
import 'package:vetcare/core/services/supabase_error_handler/supabase_error_handler.dart';
import 'package:vetcare/core/services/supabase_error_handler/supabase_error_model.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';


part 'booking_state.freezed.dart';

@freezed
abstract class BookingState with _$BookingState {
  const factory BookingState({
    @Default([]) List<ClinicModel> clinics,
    @Default([]) List<BookingServiceModel> services,
    @Default(false) bool clinicsLoading,
    @Default(false) bool servicesLoading,
    String? selectedClinicId,
    BookingServiceModel? selectedService,
    SupabaseErrorModel? clinicsError,
    SupabaseErrorModel? servicesError,
  }) = _BookingState;
}

// @freezed
// class BookingState with _$BookingState {
//   const factory BookingState.initial() = _Initial;
//   const factory BookingState.clinicsServicesLoading() = ServicesLoading;
//   const factory BookingState.clinicsServicesLoaded(List<ClinicModel>? clinics,List<BookingServiceModel>? services) = ServicesLoaded;
//   const factory BookingState.clinicsServicesFailure(SupabaseErrorHandler error) = ServicesError;
// }
