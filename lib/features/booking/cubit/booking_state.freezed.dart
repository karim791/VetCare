// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingState {

 List<ClinicModel> get clinics; List<BookingServiceModel> get services; bool get clinicsLoading; bool get servicesLoading; String? get selectedClinicId; BookingServiceModel? get selectedService; SupabaseErrorModel? get clinicsError; SupabaseErrorModel? get servicesError; List<AppointmentSlotModel> get slots; bool get slotsLoading; DateTime? get selectedDate; AppointmentSlotModel? get selectedSlot; SupabaseErrorModel? get slotsError; List<PetModel> get pets; bool get petsLoading; String? get selectedPetId; SupabaseErrorModel? get petsError; DoctorModel? get selectedDoctor; bool get doctorLoading; SupabaseErrorModel? get doctorError; bool get bookingLoading; bool get bookingConfirmed; SupabaseErrorModel? get bookingError;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&const DeepCollectionEquality().equals(other.clinics, _this.clinics)&&const DeepCollectionEquality().equals(other.services, _this.services)&&(identical(other.clinicsLoading, _this.clinicsLoading) || other.clinicsLoading == _this.clinicsLoading)&&(identical(other.servicesLoading, _this.servicesLoading) || other.servicesLoading == _this.servicesLoading)&&(identical(other.selectedClinicId, _this.selectedClinicId) || other.selectedClinicId == _this.selectedClinicId)&&(identical(other.selectedService, _this.selectedService) || other.selectedService == _this.selectedService)&&(identical(other.clinicsError, _this.clinicsError) || other.clinicsError == _this.clinicsError)&&(identical(other.servicesError, _this.servicesError) || other.servicesError == _this.servicesError)&&const DeepCollectionEquality().equals(other.slots, _this.slots)&&(identical(other.slotsLoading, _this.slotsLoading) || other.slotsLoading == _this.slotsLoading)&&(identical(other.selectedDate, _this.selectedDate) || other.selectedDate == _this.selectedDate)&&(identical(other.selectedSlot, _this.selectedSlot) || other.selectedSlot == _this.selectedSlot)&&(identical(other.slotsError, _this.slotsError) || other.slotsError == _this.slotsError)&&const DeepCollectionEquality().equals(other.pets, _this.pets)&&(identical(other.petsLoading, _this.petsLoading) || other.petsLoading == _this.petsLoading)&&(identical(other.selectedPetId, _this.selectedPetId) || other.selectedPetId == _this.selectedPetId)&&(identical(other.petsError, _this.petsError) || other.petsError == _this.petsError)&&(identical(other.selectedDoctor, _this.selectedDoctor) || other.selectedDoctor == _this.selectedDoctor)&&(identical(other.doctorLoading, _this.doctorLoading) || other.doctorLoading == _this.doctorLoading)&&(identical(other.doctorError, _this.doctorError) || other.doctorError == _this.doctorError)&&(identical(other.bookingLoading, _this.bookingLoading) || other.bookingLoading == _this.bookingLoading)&&(identical(other.bookingConfirmed, _this.bookingConfirmed) || other.bookingConfirmed == _this.bookingConfirmed)&&(identical(other.bookingError, _this.bookingError) || other.bookingError == _this.bookingError));
}


@override
int get hashCode {
  final _this = this as BookingState;
  return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_this.clinics),const DeepCollectionEquality().hash(_this.services),_this.clinicsLoading,_this.servicesLoading,_this.selectedClinicId,_this.selectedService,_this.clinicsError,_this.servicesError,const DeepCollectionEquality().hash(_this.slots),_this.slotsLoading,_this.selectedDate,_this.selectedSlot,_this.slotsError,const DeepCollectionEquality().hash(_this.pets),_this.petsLoading,_this.selectedPetId,_this.petsError,_this.selectedDoctor,_this.doctorLoading,_this.doctorError,_this.bookingLoading,_this.bookingConfirmed,_this.bookingError]);
}

@override
String toString() {
  final _this = this as BookingState;
  return 'BookingState(clinics: ${_this.clinics}, services: ${_this.services}, clinicsLoading: ${_this.clinicsLoading}, servicesLoading: ${_this.servicesLoading}, selectedClinicId: ${_this.selectedClinicId}, selectedService: ${_this.selectedService}, clinicsError: ${_this.clinicsError}, servicesError: ${_this.servicesError}, slots: ${_this.slots}, slotsLoading: ${_this.slotsLoading}, selectedDate: ${_this.selectedDate}, selectedSlot: ${_this.selectedSlot}, slotsError: ${_this.slotsError}, pets: ${_this.pets}, petsLoading: ${_this.petsLoading}, selectedPetId: ${_this.selectedPetId}, petsError: ${_this.petsError}, selectedDoctor: ${_this.selectedDoctor}, doctorLoading: ${_this.doctorLoading}, doctorError: ${_this.doctorError}, bookingLoading: ${_this.bookingLoading}, bookingConfirmed: ${_this.bookingConfirmed}, bookingError: ${_this.bookingError})';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 List<ClinicModel> clinics, List<BookingServiceModel> services, bool clinicsLoading, bool servicesLoading, String? selectedClinicId, BookingServiceModel? selectedService, SupabaseErrorModel? clinicsError, SupabaseErrorModel? servicesError, List<AppointmentSlotModel> slots, bool slotsLoading, DateTime? selectedDate, AppointmentSlotModel? selectedSlot, SupabaseErrorModel? slotsError, List<PetModel> pets, bool petsLoading, String? selectedPetId, SupabaseErrorModel? petsError, DoctorModel? selectedDoctor, bool doctorLoading, SupabaseErrorModel? doctorError, bool bookingLoading, bool bookingConfirmed, SupabaseErrorModel? bookingError
});




}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? clinics = null,Object? services = null,Object? clinicsLoading = null,Object? servicesLoading = null,Object? selectedClinicId = freezed,Object? selectedService = freezed,Object? clinicsError = freezed,Object? servicesError = freezed,Object? slots = null,Object? slotsLoading = null,Object? selectedDate = freezed,Object? selectedSlot = freezed,Object? slotsError = freezed,Object? pets = null,Object? petsLoading = null,Object? selectedPetId = freezed,Object? petsError = freezed,Object? selectedDoctor = freezed,Object? doctorLoading = null,Object? doctorError = freezed,Object? bookingLoading = null,Object? bookingConfirmed = null,Object? bookingError = freezed,}) {
  return _then(BookingState(
clinics: null == clinics ? _self.clinics : clinics // ignore: cast_nullable_to_non_nullable
as List<ClinicModel>,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<BookingServiceModel>,clinicsLoading: null == clinicsLoading ? _self.clinicsLoading : clinicsLoading // ignore: cast_nullable_to_non_nullable
as bool,servicesLoading: null == servicesLoading ? _self.servicesLoading : servicesLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedClinicId: freezed == selectedClinicId ? _self.selectedClinicId : selectedClinicId // ignore: cast_nullable_to_non_nullable
as String?,selectedService: freezed == selectedService ? _self.selectedService : selectedService // ignore: cast_nullable_to_non_nullable
as BookingServiceModel?,clinicsError: freezed == clinicsError ? _self.clinicsError : clinicsError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,servicesError: freezed == servicesError ? _self.servicesError : servicesError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<AppointmentSlotModel>,slotsLoading: null == slotsLoading ? _self.slotsLoading : slotsLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedSlot: freezed == selectedSlot ? _self.selectedSlot : selectedSlot // ignore: cast_nullable_to_non_nullable
as AppointmentSlotModel?,slotsError: freezed == slotsError ? _self.slotsError : slotsError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,pets: null == pets ? _self.pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetModel>,petsLoading: null == petsLoading ? _self.petsLoading : petsLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedPetId: freezed == selectedPetId ? _self.selectedPetId : selectedPetId // ignore: cast_nullable_to_non_nullable
as String?,petsError: freezed == petsError ? _self.petsError : petsError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,selectedDoctor: freezed == selectedDoctor ? _self.selectedDoctor : selectedDoctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,doctorLoading: null == doctorLoading ? _self.doctorLoading : doctorLoading // ignore: cast_nullable_to_non_nullable
as bool,doctorError: freezed == doctorError ? _self.doctorError : doctorError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,bookingLoading: null == bookingLoading ? _self.bookingLoading : bookingLoading // ignore: cast_nullable_to_non_nullable
as bool,bookingConfirmed: null == bookingConfirmed ? _self.bookingConfirmed : bookingConfirmed // ignore: cast_nullable_to_non_nullable
as bool,bookingError: freezed == bookingError ? _self.bookingError : bookingError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingState].
extension BookingStatePatterns on BookingState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingState value)  $default,){
final _that = this;
switch (_that) {
case _BookingState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ClinicModel> clinics,  List<BookingServiceModel> services,  bool clinicsLoading,  bool servicesLoading,  String? selectedClinicId,  BookingServiceModel? selectedService,  SupabaseErrorModel? clinicsError,  SupabaseErrorModel? servicesError,  List<AppointmentSlotModel> slots,  bool slotsLoading,  DateTime? selectedDate,  AppointmentSlotModel? selectedSlot,  SupabaseErrorModel? slotsError,  List<PetModel> pets,  bool petsLoading,  String? selectedPetId,  SupabaseErrorModel? petsError,  DoctorModel? selectedDoctor,  bool doctorLoading,  SupabaseErrorModel? doctorError,  bool bookingLoading,  bool bookingConfirmed,  SupabaseErrorModel? bookingError)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.clinics,_that.services,_that.clinicsLoading,_that.servicesLoading,_that.selectedClinicId,_that.selectedService,_that.clinicsError,_that.servicesError,_that.slots,_that.slotsLoading,_that.selectedDate,_that.selectedSlot,_that.slotsError,_that.pets,_that.petsLoading,_that.selectedPetId,_that.petsError,_that.selectedDoctor,_that.doctorLoading,_that.doctorError,_that.bookingLoading,_that.bookingConfirmed,_that.bookingError);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ClinicModel> clinics,  List<BookingServiceModel> services,  bool clinicsLoading,  bool servicesLoading,  String? selectedClinicId,  BookingServiceModel? selectedService,  SupabaseErrorModel? clinicsError,  SupabaseErrorModel? servicesError,  List<AppointmentSlotModel> slots,  bool slotsLoading,  DateTime? selectedDate,  AppointmentSlotModel? selectedSlot,  SupabaseErrorModel? slotsError,  List<PetModel> pets,  bool petsLoading,  String? selectedPetId,  SupabaseErrorModel? petsError,  DoctorModel? selectedDoctor,  bool doctorLoading,  SupabaseErrorModel? doctorError,  bool bookingLoading,  bool bookingConfirmed,  SupabaseErrorModel? bookingError)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.clinics,_that.services,_that.clinicsLoading,_that.servicesLoading,_that.selectedClinicId,_that.selectedService,_that.clinicsError,_that.servicesError,_that.slots,_that.slotsLoading,_that.selectedDate,_that.selectedSlot,_that.slotsError,_that.pets,_that.petsLoading,_that.selectedPetId,_that.petsError,_that.selectedDoctor,_that.doctorLoading,_that.doctorError,_that.bookingLoading,_that.bookingConfirmed,_that.bookingError);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ClinicModel> clinics,  List<BookingServiceModel> services,  bool clinicsLoading,  bool servicesLoading,  String? selectedClinicId,  BookingServiceModel? selectedService,  SupabaseErrorModel? clinicsError,  SupabaseErrorModel? servicesError,  List<AppointmentSlotModel> slots,  bool slotsLoading,  DateTime? selectedDate,  AppointmentSlotModel? selectedSlot,  SupabaseErrorModel? slotsError,  List<PetModel> pets,  bool petsLoading,  String? selectedPetId,  SupabaseErrorModel? petsError,  DoctorModel? selectedDoctor,  bool doctorLoading,  SupabaseErrorModel? doctorError,  bool bookingLoading,  bool bookingConfirmed,  SupabaseErrorModel? bookingError)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.clinics,_that.services,_that.clinicsLoading,_that.servicesLoading,_that.selectedClinicId,_that.selectedService,_that.clinicsError,_that.servicesError,_that.slots,_that.slotsLoading,_that.selectedDate,_that.selectedSlot,_that.slotsError,_that.pets,_that.petsLoading,_that.selectedPetId,_that.petsError,_that.selectedDoctor,_that.doctorLoading,_that.doctorError,_that.bookingLoading,_that.bookingConfirmed,_that.bookingError);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState implements BookingState {
  const _BookingState({ List<ClinicModel> clinics = const [],  List<BookingServiceModel> services = const [], this.clinicsLoading = false, this.servicesLoading = false, this.selectedClinicId, this.selectedService, this.clinicsError, this.servicesError,  List<AppointmentSlotModel> slots = const [], this.slotsLoading = false, this.selectedDate, this.selectedSlot, this.slotsError,  List<PetModel> pets = const [], this.petsLoading = false, this.selectedPetId, this.petsError, this.selectedDoctor, this.doctorLoading = false, this.doctorError, this.bookingLoading = false, this.bookingConfirmed = false, this.bookingError}): _clinics = clinics,_services = services,_slots = slots,_pets = pets;
  

 final  List<ClinicModel> _clinics;
@override@JsonKey() List<ClinicModel> get clinics {
  if (_clinics is EqualUnmodifiableListView) return _clinics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clinics);
}

 final  List<BookingServiceModel> _services;
@override@JsonKey() List<BookingServiceModel> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}

@override@JsonKey() final  bool clinicsLoading;
@override@JsonKey() final  bool servicesLoading;
@override final  String? selectedClinicId;
@override final  BookingServiceModel? selectedService;
@override final  SupabaseErrorModel? clinicsError;
@override final  SupabaseErrorModel? servicesError;
 final  List<AppointmentSlotModel> _slots;
@override@JsonKey() List<AppointmentSlotModel> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}

@override@JsonKey() final  bool slotsLoading;
@override final  DateTime? selectedDate;
@override final  AppointmentSlotModel? selectedSlot;
@override final  SupabaseErrorModel? slotsError;
 final  List<PetModel> _pets;
@override@JsonKey() List<PetModel> get pets {
  if (_pets is EqualUnmodifiableListView) return _pets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pets);
}

@override@JsonKey() final  bool petsLoading;
@override final  String? selectedPetId;
@override final  SupabaseErrorModel? petsError;
@override final  DoctorModel? selectedDoctor;
@override@JsonKey() final  bool doctorLoading;
@override final  SupabaseErrorModel? doctorError;
@override@JsonKey() final  bool bookingLoading;
@override@JsonKey() final  bool bookingConfirmed;
@override final  SupabaseErrorModel? bookingError;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&const DeepCollectionEquality().equals(other.clinics, _clinics)&&const DeepCollectionEquality().equals(other.services, _services)&&(identical(other.clinicsLoading, clinicsLoading) || other.clinicsLoading == clinicsLoading)&&(identical(other.servicesLoading, servicesLoading) || other.servicesLoading == servicesLoading)&&(identical(other.selectedClinicId, selectedClinicId) || other.selectedClinicId == selectedClinicId)&&(identical(other.selectedService, selectedService) || other.selectedService == selectedService)&&(identical(other.clinicsError, clinicsError) || other.clinicsError == clinicsError)&&(identical(other.servicesError, servicesError) || other.servicesError == servicesError)&&const DeepCollectionEquality().equals(other.slots, _slots)&&(identical(other.slotsLoading, slotsLoading) || other.slotsLoading == slotsLoading)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.selectedSlot, selectedSlot) || other.selectedSlot == selectedSlot)&&(identical(other.slotsError, slotsError) || other.slotsError == slotsError)&&const DeepCollectionEquality().equals(other.pets, _pets)&&(identical(other.petsLoading, petsLoading) || other.petsLoading == petsLoading)&&(identical(other.selectedPetId, selectedPetId) || other.selectedPetId == selectedPetId)&&(identical(other.petsError, petsError) || other.petsError == petsError)&&(identical(other.selectedDoctor, selectedDoctor) || other.selectedDoctor == selectedDoctor)&&(identical(other.doctorLoading, doctorLoading) || other.doctorLoading == doctorLoading)&&(identical(other.doctorError, doctorError) || other.doctorError == doctorError)&&(identical(other.bookingLoading, bookingLoading) || other.bookingLoading == bookingLoading)&&(identical(other.bookingConfirmed, bookingConfirmed) || other.bookingConfirmed == bookingConfirmed)&&(identical(other.bookingError, bookingError) || other.bookingError == bookingError));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,const DeepCollectionEquality().hash(_clinics),const DeepCollectionEquality().hash(_services),clinicsLoading,servicesLoading,selectedClinicId,selectedService,clinicsError,servicesError,const DeepCollectionEquality().hash(_slots),slotsLoading,selectedDate,selectedSlot,slotsError,const DeepCollectionEquality().hash(_pets),petsLoading,selectedPetId,petsError,selectedDoctor,doctorLoading,doctorError,bookingLoading,bookingConfirmed,bookingError]);
}

@override
String toString() {
    return 'BookingState(clinics: $clinics, services: $services, clinicsLoading: $clinicsLoading, servicesLoading: $servicesLoading, selectedClinicId: $selectedClinicId, selectedService: $selectedService, clinicsError: $clinicsError, servicesError: $servicesError, slots: $slots, slotsLoading: $slotsLoading, selectedDate: $selectedDate, selectedSlot: $selectedSlot, slotsError: $slotsError, pets: $pets, petsLoading: $petsLoading, selectedPetId: $selectedPetId, petsError: $petsError, selectedDoctor: $selectedDoctor, doctorLoading: $doctorLoading, doctorError: $doctorError, bookingLoading: $bookingLoading, bookingConfirmed: $bookingConfirmed, bookingError: $bookingError)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 List<ClinicModel> clinics, List<BookingServiceModel> services, bool clinicsLoading, bool servicesLoading, String? selectedClinicId, BookingServiceModel? selectedService, SupabaseErrorModel? clinicsError, SupabaseErrorModel? servicesError, List<AppointmentSlotModel> slots, bool slotsLoading, DateTime? selectedDate, AppointmentSlotModel? selectedSlot, SupabaseErrorModel? slotsError, List<PetModel> pets, bool petsLoading, String? selectedPetId, SupabaseErrorModel? petsError, DoctorModel? selectedDoctor, bool doctorLoading, SupabaseErrorModel? doctorError, bool bookingLoading, bool bookingConfirmed, SupabaseErrorModel? bookingError
});




}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? clinics = null,Object? services = null,Object? clinicsLoading = null,Object? servicesLoading = null,Object? selectedClinicId = freezed,Object? selectedService = freezed,Object? clinicsError = freezed,Object? servicesError = freezed,Object? slots = null,Object? slotsLoading = null,Object? selectedDate = freezed,Object? selectedSlot = freezed,Object? slotsError = freezed,Object? pets = null,Object? petsLoading = null,Object? selectedPetId = freezed,Object? petsError = freezed,Object? selectedDoctor = freezed,Object? doctorLoading = null,Object? doctorError = freezed,Object? bookingLoading = null,Object? bookingConfirmed = null,Object? bookingError = freezed,}) {
  return _then(_BookingState(
clinics: null == clinics ? _self._clinics : clinics // ignore: cast_nullable_to_non_nullable
as List<ClinicModel>,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<BookingServiceModel>,clinicsLoading: null == clinicsLoading ? _self.clinicsLoading : clinicsLoading // ignore: cast_nullable_to_non_nullable
as bool,servicesLoading: null == servicesLoading ? _self.servicesLoading : servicesLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedClinicId: freezed == selectedClinicId ? _self.selectedClinicId : selectedClinicId // ignore: cast_nullable_to_non_nullable
as String?,selectedService: freezed == selectedService ? _self.selectedService : selectedService // ignore: cast_nullable_to_non_nullable
as BookingServiceModel?,clinicsError: freezed == clinicsError ? _self.clinicsError : clinicsError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,servicesError: freezed == servicesError ? _self.servicesError : servicesError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<AppointmentSlotModel>,slotsLoading: null == slotsLoading ? _self.slotsLoading : slotsLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedSlot: freezed == selectedSlot ? _self.selectedSlot : selectedSlot // ignore: cast_nullable_to_non_nullable
as AppointmentSlotModel?,slotsError: freezed == slotsError ? _self.slotsError : slotsError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,pets: null == pets ? _self._pets : pets // ignore: cast_nullable_to_non_nullable
as List<PetModel>,petsLoading: null == petsLoading ? _self.petsLoading : petsLoading // ignore: cast_nullable_to_non_nullable
as bool,selectedPetId: freezed == selectedPetId ? _self.selectedPetId : selectedPetId // ignore: cast_nullable_to_non_nullable
as String?,petsError: freezed == petsError ? _self.petsError : petsError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,selectedDoctor: freezed == selectedDoctor ? _self.selectedDoctor : selectedDoctor // ignore: cast_nullable_to_non_nullable
as DoctorModel?,doctorLoading: null == doctorLoading ? _self.doctorLoading : doctorLoading // ignore: cast_nullable_to_non_nullable
as bool,doctorError: freezed == doctorError ? _self.doctorError : doctorError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,bookingLoading: null == bookingLoading ? _self.bookingLoading : bookingLoading // ignore: cast_nullable_to_non_nullable
as bool,bookingConfirmed: null == bookingConfirmed ? _self.bookingConfirmed : bookingConfirmed // ignore: cast_nullable_to_non_nullable
as bool,bookingError: freezed == bookingError ? _self.bookingError : bookingError // ignore: cast_nullable_to_non_nullable
as SupabaseErrorModel?,
  ));
}


}

// dart format on
