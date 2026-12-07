import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vetcare/core/models/appointment_model.dart';
import 'package:vetcare/core/services/api_result.dart';
import 'package:vetcare/features/visits/cubit/visits_state.dart';
import 'package:vetcare/features/visits/services/visits_services.dart';

class VisitsCubit extends Cubit<VisitsState> {
  final VisitsServices _visitsServices;
  VisitsCubit(this._visitsServices) : super(VisitsState.initial());

  Future<void> fetchAppointmentsList({required String status}) async {
    emit(VisitsState.loading());
    final appointments = await _visitsServices.fetchAppointments(status);
    List<AppointmentModel> updatedAppointments = [];
    appointments.when(
      success: (appointments) async {
        for (final appointment in appointments) {
          final data = await _visitsServices.fetchAppointmentNames(
            appointment.id,
          );

          if (data.isEmpty) {
            updatedAppointments.add(appointment);
            continue;
          }

          final doctorName = data.first['doctor_name'] as String?;
          final clinicName = data.first['clinic_name'] as String?;



          updatedAppointments.add(
            appointment.copyWith(
              doctorName: doctorName,
              clinicName: clinicName,
            ),
          );
        }
        emit(VisitsState.loaded(updatedAppointments));
      },
      failure: (error) => emit(VisitsState.failure(error)),
    );
  }

  Future<ApiResult<void>> cancelAppointment(String appointmentId) async {
  final result = await _visitsServices.cancelAppointment(appointmentId);

  await result.when<Future<void>>(
    success: (_) async {
      if (!isClosed) {
        await fetchAppointmentsList(status: 'confirmed');
      }
    },
    failure: (_) async {},
  );

  return result;
}
}
