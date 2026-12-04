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

// const bookingServicesItems = [
//   BookingServiceModel(
//     name: 'Annual wellness check',
//     duration: 45,
//     price: 65,
//     icon: Icons.medical_services_outlined,
//   ),
//   BookingServiceModel(
//     name: 'Vaccination',
//     duration: 30,
//     price: 40,
//     icon: Icons.verified_user_outlined,
//   ),
//   BookingServiceModel(
//     name: 'Dental consultation',
//     duration: 30,
//     price: 55,
//     icon: Icons.pets_outlined,
//   ),
//   BookingServiceModel(
//     name: 'General concern',
//     duration: 30,
//     price: 55,
//     icon: Icons.help_outline,
//   ),
// ];
