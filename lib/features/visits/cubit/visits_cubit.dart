import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vetcare/core/services/api_result.dart';
import 'package:vetcare/features/visits/cubit/visits_state.dart';
import 'package:vetcare/features/visits/services/visits_services.dart';

class VisitsCubit extends Cubit<VisitsState> {
  final VisitsServices _visitsServices;
  VisitsCubit(this._visitsServices) : super(VisitsState.initial());

  Future<void> fetchAppointmentsList({required String status}) async {
    emit(VisitsState.loading());
    final appointments = await _visitsServices.fetchAppointments(status);
    appointments.when(
      success: (appointments) {
        emit(VisitsState.loaded(appointments));
      },
      failure: (error) => emit(VisitsState.failure(error)),
    );
  }
}
