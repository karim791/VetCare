import 'package:vetcare/core/services/supabase_database_services.dart';

import '../../../core/models/appointment_model.dart';
import '../../../core/services/api_result.dart';
import '../../../core/services/supabase_error_handler/supabase_error_handler.dart';

abstract class VisitsServices {
  Future<ApiResult<List<AppointmentModel>>> fetchAppointments(String status);
}

class VisitsServicesImpl implements VisitsServices {
  final SupabaseDatabaseServices supabaseDatabaseServices;
  const VisitsServicesImpl(this.supabaseDatabaseServices);

  @override
  Future<ApiResult<List<AppointmentModel>>> fetchAppointments(String status) async {
    try {
      final result = await supabaseDatabaseServices.fetchRows(
        table: 'appointments',
        builder: (Map<String, dynamic> data, String id) =>
            AppointmentModel.fromJson(data),
            filter: (query) => query.eq('status',status ),
      );
      return ApiResult.success(result);
    } catch (error, stackTrace) {
      return ApiResult.failure(SupabaseErrorHandler.handle(error, stackTrace));
    }
  }
}
