// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

part 'appointment_model.g.dart';

enum AppointmentStatus {
  @JsonValue('confirmed')
  confirmed,

  @JsonValue('completed')
  completed,

  @JsonValue('cancelled')
  cancelled,
}

@JsonSerializable()
class AppointmentModel {
  final String id;

  @JsonKey(name: 'pet_id')
  final String petId;

  @JsonKey(name: 'slot_id')
  final String slotId;

  final String? reason;

  final AppointmentStatus status;

  final DateTime appointment;

  final String? doctorName;
  final String? clinicName;


  const AppointmentModel({
    required this.id,
    required this.petId,
    required this.slotId,
    this.reason,
    required this.status,
    required this.appointment,
    this.doctorName='doctor name',
    this.clinicName='clinic name',
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) =>
      _$AppointmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppointmentModelToJson(this);

  

  AppointmentModel copyWith({
    String? id,
    String? petId,
    String? slotId,
    String? reason,
    AppointmentStatus? status,
    DateTime? appointment,
    String? doctorName,
    String? clinicName,
  }) {
    return AppointmentModel(
      id: id ?? this.id,
      petId: petId ?? this.petId,
      slotId: slotId ?? this.slotId,
      reason: reason ?? this.reason,
      status: status ?? this.status,
      appointment: appointment ?? this.appointment,
      doctorName: doctorName ?? this.doctorName,
      clinicName: clinicName ?? this.clinicName,
    );
  }
}
