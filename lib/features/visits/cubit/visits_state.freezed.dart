// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'visits_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VisitsState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsState()';
}


}

/// @nodoc
class $VisitsStateCopyWith<$Res>  {
$VisitsStateCopyWith(VisitsState _, $Res Function(VisitsState) __);
}


/// Adds pattern-matching-related methods to [VisitsState].
extension VisitsStatePatterns on VisitsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( VisitsLoading value)?  loading,TResult Function( VisitsLoaded value)?  loaded,TResult Function( VisitsFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case VisitsLoading() when loading != null:
return loading(_that);case VisitsLoaded() when loaded != null:
return loaded(_that);case VisitsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( VisitsLoading value)  loading,required TResult Function( VisitsLoaded value)  loaded,required TResult Function( VisitsFailure value)  failure,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case VisitsLoading():
return loading(_that);case VisitsLoaded():
return loaded(_that);case VisitsFailure():
return failure(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( VisitsLoading value)?  loading,TResult? Function( VisitsLoaded value)?  loaded,TResult? Function( VisitsFailure value)?  failure,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case VisitsLoading() when loading != null:
return loading(_that);case VisitsLoaded() when loaded != null:
return loaded(_that);case VisitsFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<AppointmentModel>? appointments)?  loaded,TResult Function( SupabaseErrorHandler error)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case VisitsLoading() when loading != null:
return loading();case VisitsLoaded() when loaded != null:
return loaded(_that.appointments);case VisitsFailure() when failure != null:
return failure(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<AppointmentModel>? appointments)  loaded,required TResult Function( SupabaseErrorHandler error)  failure,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case VisitsLoading():
return loading();case VisitsLoaded():
return loaded(_that.appointments);case VisitsFailure():
return failure(_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<AppointmentModel>? appointments)?  loaded,TResult? Function( SupabaseErrorHandler error)?  failure,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case VisitsLoading() when loading != null:
return loading();case VisitsLoaded() when loaded != null:
return loaded(_that.appointments);case VisitsFailure() when failure != null:
return failure(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements VisitsState {
  const _Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsState.initial()';
}


}




/// @nodoc


class VisitsLoading implements VisitsState {
  const VisitsLoading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'VisitsState.loading()';
}


}




/// @nodoc


class VisitsLoaded implements VisitsState {
  const VisitsLoaded( List<AppointmentModel>? appointments): _appointments = appointments;
  

 final  List<AppointmentModel>? _appointments;
 List<AppointmentModel>? get appointments {
  final value = _appointments;
  if (value == null) return null;
  if (_appointments is EqualUnmodifiableListView) return _appointments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitsLoadedCopyWith<VisitsLoaded> get copyWith => _$VisitsLoadedCopyWithImpl<VisitsLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsLoaded&&const DeepCollectionEquality().equals(other.appointments, _appointments));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_appointments));
}

@override
String toString() {
    return 'VisitsState.loaded(appointments: $appointments)';
}


}

/// @nodoc
abstract mixin class $VisitsLoadedCopyWith<$Res> implements $VisitsStateCopyWith<$Res> {
  factory $VisitsLoadedCopyWith(VisitsLoaded value, $Res Function(VisitsLoaded) _then) = _$VisitsLoadedCopyWithImpl;
@useResult
$Res call({
 List<AppointmentModel>? appointments
});




}
/// @nodoc
class _$VisitsLoadedCopyWithImpl<$Res>
    implements $VisitsLoadedCopyWith<$Res> {
  _$VisitsLoadedCopyWithImpl(this._self, this._then);

  final VisitsLoaded _self;
  final $Res Function(VisitsLoaded) _then;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? appointments = freezed,}) {
  return _then(VisitsLoaded(
freezed == appointments ? _self._appointments : appointments // ignore: cast_nullable_to_non_nullable
as List<AppointmentModel>?,
  ));
}


}

/// @nodoc


class VisitsFailure implements VisitsState {
  const VisitsFailure(this.error);
  

 final  SupabaseErrorHandler error;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VisitsFailureCopyWith<VisitsFailure> get copyWith => _$VisitsFailureCopyWithImpl<VisitsFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VisitsFailure&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error);
}

@override
String toString() {
    return 'VisitsState.failure(error: $error)';
}


}

/// @nodoc
abstract mixin class $VisitsFailureCopyWith<$Res> implements $VisitsStateCopyWith<$Res> {
  factory $VisitsFailureCopyWith(VisitsFailure value, $Res Function(VisitsFailure) _then) = _$VisitsFailureCopyWithImpl;
@useResult
$Res call({
 SupabaseErrorHandler error
});




}
/// @nodoc
class _$VisitsFailureCopyWithImpl<$Res>
    implements $VisitsFailureCopyWith<$Res> {
  _$VisitsFailureCopyWithImpl(this._self, this._then);

  final VisitsFailure _self;
  final $Res Function(VisitsFailure) _then;

/// Create a copy of VisitsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(VisitsFailure(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as SupabaseErrorHandler,
  ));
}


}

// dart format on
