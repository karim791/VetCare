import 'package:vetcare/core/models/clinic_model.dart';
import 'package:vetcare/core/services/api_result.dart';
import 'package:vetcare/core/services/supabase_database_services.dart';
import 'package:vetcare/features/booking/models/booking_services_model.dart';

import '../../../core/services/supabase_error_handler/supabase_error_handler.dart';

abstract class BookingServices {
  Future<ApiResult<List<ClinicModel>>> fetchClinics();
  Future<ApiResult<List<BookingServiceModel>>> fetchBookingServices(
    String clinicId,
  );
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
}
