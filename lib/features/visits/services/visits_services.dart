import 'package:vetcare/core/services/supabase_database_services.dart';

import '../../../core/models/appointment_model.dart';
import '../../../core/services/api_result.dart';
import '../../../core/services/supabase_error_handler/supabase_error_handler.dart';

abstract class VisitsServices {
  Future<ApiResult<List<AppointmentModel>>> fetchAppointments(String status);
  Future<List<Map<String, dynamic>>> fetchAppointmentNames(
    String appointmentId,
  );
  Future<ApiResult<void>> cancelAppointment(String appointmentId);
}

class VisitsServicesImpl implements VisitsServices {
  final SupabaseDatabaseServices supabaseDatabaseServices;
  const VisitsServicesImpl({required this.supabaseDatabaseServices});

  @override
  Future<ApiResult<List<AppointmentModel>>> fetchAppointments(
    String status,
  ) async {
    try {
      final result = await supabaseDatabaseServices.fetchAppointments(status: status);
      return ApiResult.success(result);
    } catch (error, stackTrace) {
      return ApiResult.failure(SupabaseErrorHandler.handle(error, stackTrace));
    }
  }

  @override
  Future<List<Map<String, dynamic>>> fetchAppointmentNames(
    String appointmentId,
  ) async {
    final response = await supabaseDatabaseServices.fetchAppointmentNames(
      appointmentId,
    );

    return response;
  }

  @override
  Future<ApiResult<void>> cancelAppointment(String appointmentId) async {
    try {
      await supabaseDatabaseServices.updateRow(
        table: 'appointments',
        values: {'status': 'cancelled'},
        column: 'id',
        value: appointmentId,
      );
      return const ApiResult<void>.success(null);
    } catch (error, stackTrace) {
      return ApiResult.failure(SupabaseErrorHandler.handle(error, stackTrace));
    }
  }
}
