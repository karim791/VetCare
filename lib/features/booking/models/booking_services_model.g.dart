// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_services_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookingServiceModel _$BookingServiceModelFromJson(Map<String, dynamic> json) =>
    BookingServiceModel(
      clinicId: json['clinic_id'] as String,
      name: json['name'] as String,
      duration: (json['duration'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$BookingServiceModelToJson(
  BookingServiceModel instance,
) => <String, dynamic>{
  'clinic_id': instance.clinicId,
  'name': instance.name,
  'duration': instance.duration,
  'price': instance.price,
};
