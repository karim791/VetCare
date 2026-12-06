import 'package:vetcare/core/models/appointment_slot_model.dart';
import 'package:vetcare/core/models/clinic_model.dart';
import 'package:vetcare/core/models/pet_model.dart';
import 'package:vetcare/core/services/api_result.dart';
import 'package:vetcare/core/services/supabase_database_services.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';

import '../../../core/models/doctor_model.dart';
import '../../../core/services/supabase_error_handler/supabase_error_handler.dart';

abstract class BookingServices {
  Future<ApiResult<List<ClinicModel>>> fetchClinics();
  Future<ApiResult<List<BookingServiceModel>>> fetchBookingServices(
    String clinicId,
  );
  Future<ApiResult<List<AppointmentSlotModel>>> fetchAppointmentSlots({
    required DateTime selectedDate,
    required String clinicId,
  });
  Future<ApiResult<List<PetModel>>> fetchpets();
  Future<ApiResult<DoctorModel>> fetchdoctorbyId(String doctorId);
  Future<ApiResult<void>> confirmBooking({
  required String petId,
  required String slotId,
  required String reason,
});
}

class BookingServicesImpl implements BookingServices {
  final SupabaseDatabaseServices supabaseDatabaseServices;

  new({required this.supabaseDatabaseServices});

  @override
  Future<ApiResult<List<ClinicModel>>> fetchClinics() async {
    try {
      final reponse = await supabaseDatabaseServices.fetchRows(
        table: 'clinics',
        builder: (Map<String, dynamic> data, String id) =>
            ClinicModel.fromJson(data),
      );
      return ApiResult.success(reponse);
    } catch (error, stackTrace) {
      return ApiResult.failure(SupabaseErrorHandler.handle(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<List<BookingServiceModel>>> fetchBookingServices(
    String clinicId,
  ) async {
    try {
      final response = await supabaseDatabaseServices.fetchRows(
        table: 'clinic_services',
        builder: (Map<String, dynamic> data, String id) =>
            BookingServiceModel.fromJson(data),
        filter: (query) => query.eq('clinic_id', clinicId),
      );
      return ApiResult.success(response);
    } catch (error, stackTrace) {
      return ApiResult.failure(SupabaseErrorHandler.handle(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<List<AppointmentSlotModel>>> fetchAppointmentSlots({
    required DateTime selectedDate,
    required String clinicId,
  }) async {
    try {
      // Midnight in Saudi Arabia = previous day at 21:00 UTC.
      final startUtc = DateTime.utc(
        selectedDate.year,
        selectedDate.month,
        selectedDate.day,
      ).subtract(const Duration(hours: 3));

      final endUtc = startUtc.add(const Duration(days: 1));

      final response = await supabaseDatabaseServices
          .fetchRows<AppointmentSlotModel>(
            table: 'appointment_slots',
            builder: (data, id) => AppointmentSlotModel.fromJson(data),
            filter: (query) => query
                .eq('clinic_id', clinicId)
                .eq('available', true)
                .gte('starts_at', startUtc.toIso8601String())
                .lt('starts_at', endUtc.toIso8601String())
                .gt('starts_at', DateTime.now().toUtc().toIso8601String()),
            sort: (a, b) => a.startsAt.compareTo(b.startsAt),
          );

      return ApiResult.success(response);
    } catch (error, stackTrace) {
      return ApiResult.failure(SupabaseErrorHandler.handle(error, stackTrace));
    }
  }

  @override
Future<ApiResult<List<PetModel>>> fetchpets() async {
  try {
    final pets =
        await supabaseDatabaseServices.fetchRows<PetModel>(
      table: 'pets',
      builder: (data, id) => PetModel.fromJson(data),
    );

    return ApiResult.success(pets);
  } catch (error, stackTrace) {
    return ApiResult.failure(
      SupabaseErrorHandler.handle(error, stackTrace),
    );
  }
}

@override
Future<ApiResult<DoctorModel>> fetchdoctorbyId(
  String doctorId,
) async {
  try {
    final doctor =
        await supabaseDatabaseServices.fetchRow<DoctorModel>(
      table: 'doctors',
      primaryKey: 'id',
      id: doctorId,
      builder: (data, id) => DoctorModel.fromJson(data),
    );

    return ApiResult.success(doctor);
  } catch (error, stackTrace) {
    return ApiResult.failure(
      SupabaseErrorHandler.handle(error, stackTrace),
    );
  }
}

@override
Future<ApiResult<void>> confirmBooking({
  required String petId,
  required String slotId,
  required String reason,
}) async {
  try {
    await supabaseDatabaseServices.insertRow(
      table: 'appointments',
      values: {
        'pet_id': petId,
        'slot_id': slotId,
        'reason': reason,
      },
    );

    return const ApiResult<void>.success(null);
  } catch (error, stackTrace) {
    return ApiResult.failure(
      SupabaseErrorHandler.handle(error, stackTrace),
    );
  }
}
}
