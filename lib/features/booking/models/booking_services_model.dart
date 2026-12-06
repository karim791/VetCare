import 'package:json_annotation/json_annotation.dart';

part 'booking_services_model.g.dart';

@JsonSerializable()
class BookingServiceModel {
  @JsonKey(name: 'clinic_id')
  final String clinicId;
  final String name;
  final int duration;
  final double price;
  


  const BookingServiceModel({
    required this.clinicId,
    required this.name,
    required this.duration,
    required this.price,
  
  });

  factory BookingServiceModel.fromJson(Map<String, dynamic> json) =>
      _$BookingServiceModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookingServiceModelToJson(this);
}


