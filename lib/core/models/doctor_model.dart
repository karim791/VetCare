import 'package:json_annotation/json_annotation.dart';

part 'doctor_model.g.dart';

@JsonSerializable()
class DoctorModel {
  final String id;
  final String name;
  final String age;
  final String? image;
   @JsonKey(name: 'created_at')
  final String createdAt;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.age,
    required this.image,
    required this.createdAt,
  });

  
  factory DoctorModel.fromJson(Map<String, dynamic> json) =>
      _$DoctorModelFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorModelToJson(this);
}
