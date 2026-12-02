import 'package:flutter/material.dart';

// TODO: Handle this from supabase
class BookingServiceModel {
  final String name;
  final int duration;
  final double price;
  final IconData icon;

  const BookingServiceModel({
    required this.name,
    required this.duration,
    required this.price,
    required this.icon,
  });
}

const bookingServicesItems = [
  BookingServiceModel(
    name: 'Annual wellness check',
    duration: 45,
    price: 65,
    icon: Icons.medical_services_outlined,
  ),
  BookingServiceModel(
    name: 'Vaccination',
    duration: 30,
    price: 40,
    icon: Icons.verified_user_outlined,
  ),
  BookingServiceModel(
    name: 'Dental consultation',
    duration: 30,
    price: 55,
    icon: Icons.pets_outlined,
  ),
  BookingServiceModel(
    name: 'General concern',
    duration: 30,
    price: 55,
    icon: Icons.help_outline,
  ),
];