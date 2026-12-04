import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vetcare/core/models/appointment_slot_model.dart';
import 'package:vetcare/core/models/clinic_model.dart';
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
    @Default([]) List<AppointmentSlotModel> slots,
@Default(false) bool slotsLoading,
DateTime? selectedDate,
AppointmentSlotModel? selectedSlot,
SupabaseErrorModel? slotsError,
  }) = _BookingState;
}

