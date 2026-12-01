import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vetcare/core/models/appointment_model.dart';
import 'package:vetcare/core/services/supabase_error_handler/supabase_error_handler.dart';

part 'visits_state.freezed.dart';

@freezed
class VisitsState with _$VisitsState {
  const factory VisitsState.initial() = _Initial;
  const factory VisitsState.loading() = VisitsLoading;
  const factory VisitsState.loaded(List<AppointmentModel>? appointments) = VisitsLoaded;
  const factory VisitsState.failure(SupabaseErrorHandler error) = VisitsFailure;
}
