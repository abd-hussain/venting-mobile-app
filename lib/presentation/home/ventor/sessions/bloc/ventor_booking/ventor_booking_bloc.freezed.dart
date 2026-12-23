// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ventor_booking_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VentorBookingEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorBookingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VentorBookingEvent()';
}


}

/// @nodoc
class $VentorBookingEventCopyWith<$Res>  {
$VentorBookingEventCopyWith(VentorBookingEvent _, $Res Function(VentorBookingEvent) __);
}


/// Adds pattern-matching-related methods to [VentorBookingEvent].
extension VentorBookingEventPatterns on VentorBookingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Submitted value)?  submitted,TResult Function( _TimeChanged value)?  timeChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that);case _TimeChanged() when timeChanged != null:
return timeChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Submitted value)  submitted,required TResult Function( _TimeChanged value)  timeChanged,}){
final _that = this;
switch (_that) {
case _Submitted():
return submitted(_that);case _TimeChanged():
return timeChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Submitted value)?  submitted,TResult? Function( _TimeChanged value)?  timeChanged,}){
final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that);case _TimeChanged() when timeChanged != null:
return timeChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String speechLanguage)?  submitted,TResult Function( DateTime scheduledAt)?  timeChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that.speechLanguage);case _TimeChanged() when timeChanged != null:
return timeChanged(_that.scheduledAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String speechLanguage)  submitted,required TResult Function( DateTime scheduledAt)  timeChanged,}) {final _that = this;
switch (_that) {
case _Submitted():
return submitted(_that.speechLanguage);case _TimeChanged():
return timeChanged(_that.scheduledAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String speechLanguage)?  submitted,TResult? Function( DateTime scheduledAt)?  timeChanged,}) {final _that = this;
switch (_that) {
case _Submitted() when submitted != null:
return submitted(_that.speechLanguage);case _TimeChanged() when timeChanged != null:
return timeChanged(_that.scheduledAt);case _:
  return null;

}
}

}

/// @nodoc


class _Submitted implements VentorBookingEvent {
  const _Submitted({required this.speechLanguage});
  

 final  String speechLanguage;

/// Create a copy of VentorBookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmittedCopyWith<_Submitted> get copyWith => __$SubmittedCopyWithImpl<_Submitted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submitted&&(identical(other.speechLanguage, speechLanguage) || other.speechLanguage == speechLanguage));
}


@override
int get hashCode => Object.hash(runtimeType,speechLanguage);

@override
String toString() {
  return 'VentorBookingEvent.submitted(speechLanguage: $speechLanguage)';
}


}

/// @nodoc
abstract mixin class _$SubmittedCopyWith<$Res> implements $VentorBookingEventCopyWith<$Res> {
  factory _$SubmittedCopyWith(_Submitted value, $Res Function(_Submitted) _then) = __$SubmittedCopyWithImpl;
@useResult
$Res call({
 String speechLanguage
});




}
/// @nodoc
class __$SubmittedCopyWithImpl<$Res>
    implements _$SubmittedCopyWith<$Res> {
  __$SubmittedCopyWithImpl(this._self, this._then);

  final _Submitted _self;
  final $Res Function(_Submitted) _then;

/// Create a copy of VentorBookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? speechLanguage = null,}) {
  return _then(_Submitted(
speechLanguage: null == speechLanguage ? _self.speechLanguage : speechLanguage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TimeChanged implements VentorBookingEvent {
  const _TimeChanged(this.scheduledAt);
  

 final  DateTime scheduledAt;

/// Create a copy of VentorBookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeChangedCopyWith<_TimeChanged> get copyWith => __$TimeChangedCopyWithImpl<_TimeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeChanged&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt));
}


@override
int get hashCode => Object.hash(runtimeType,scheduledAt);

@override
String toString() {
  return 'VentorBookingEvent.timeChanged(scheduledAt: $scheduledAt)';
}


}

/// @nodoc
abstract mixin class _$TimeChangedCopyWith<$Res> implements $VentorBookingEventCopyWith<$Res> {
  factory _$TimeChangedCopyWith(_TimeChanged value, $Res Function(_TimeChanged) _then) = __$TimeChangedCopyWithImpl;
@useResult
$Res call({
 DateTime scheduledAt
});




}
/// @nodoc
class __$TimeChangedCopyWithImpl<$Res>
    implements _$TimeChangedCopyWith<$Res> {
  __$TimeChangedCopyWithImpl(this._self, this._then);

  final _TimeChanged _self;
  final $Res Function(_TimeChanged) _then;

/// Create a copy of VentorBookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scheduledAt = null,}) {
  return _then(_TimeChanged(
null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$VentorBookingState {

 DateTime get scheduledAt; VentorBookingStatus get status; BookSessionFailureKind? get failure; String get errorMessage;
/// Create a copy of VentorBookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VentorBookingStateCopyWith<VentorBookingState> get copyWith => _$VentorBookingStateCopyWithImpl<VentorBookingState>(this as VentorBookingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorBookingState&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,scheduledAt,status,failure,errorMessage);

@override
String toString() {
  return 'VentorBookingState(scheduledAt: $scheduledAt, status: $status, failure: $failure, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $VentorBookingStateCopyWith<$Res>  {
  factory $VentorBookingStateCopyWith(VentorBookingState value, $Res Function(VentorBookingState) _then) = _$VentorBookingStateCopyWithImpl;
@useResult
$Res call({
 DateTime scheduledAt, VentorBookingStatus status, BookSessionFailureKind? failure, String errorMessage
});




}
/// @nodoc
class _$VentorBookingStateCopyWithImpl<$Res>
    implements $VentorBookingStateCopyWith<$Res> {
  _$VentorBookingStateCopyWithImpl(this._self, this._then);

  final VentorBookingState _self;
  final $Res Function(VentorBookingState) _then;

/// Create a copy of VentorBookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scheduledAt = null,Object? status = null,Object? failure = freezed,Object? errorMessage = null,}) {
  return _then(_self.copyWith(
scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VentorBookingStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as BookSessionFailureKind?,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VentorBookingState].
extension VentorBookingStatePatterns on VentorBookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VentorBookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VentorBookingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VentorBookingState value)  $default,){
final _that = this;
switch (_that) {
case _VentorBookingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VentorBookingState value)?  $default,){
final _that = this;
switch (_that) {
case _VentorBookingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime scheduledAt,  VentorBookingStatus status,  BookSessionFailureKind? failure,  String errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VentorBookingState() when $default != null:
return $default(_that.scheduledAt,_that.status,_that.failure,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime scheduledAt,  VentorBookingStatus status,  BookSessionFailureKind? failure,  String errorMessage)  $default,) {final _that = this;
switch (_that) {
case _VentorBookingState():
return $default(_that.scheduledAt,_that.status,_that.failure,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime scheduledAt,  VentorBookingStatus status,  BookSessionFailureKind? failure,  String errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _VentorBookingState() when $default != null:
return $default(_that.scheduledAt,_that.status,_that.failure,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _VentorBookingState implements VentorBookingState {
  const _VentorBookingState({required this.scheduledAt, this.status = VentorBookingStatus.idle, this.failure, this.errorMessage = ''});
  

@override final  DateTime scheduledAt;
@override@JsonKey() final  VentorBookingStatus status;
@override final  BookSessionFailureKind? failure;
@override@JsonKey() final  String errorMessage;

/// Create a copy of VentorBookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VentorBookingStateCopyWith<_VentorBookingState> get copyWith => __$VentorBookingStateCopyWithImpl<_VentorBookingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VentorBookingState&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,scheduledAt,status,failure,errorMessage);

@override
String toString() {
  return 'VentorBookingState(scheduledAt: $scheduledAt, status: $status, failure: $failure, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$VentorBookingStateCopyWith<$Res> implements $VentorBookingStateCopyWith<$Res> {
  factory _$VentorBookingStateCopyWith(_VentorBookingState value, $Res Function(_VentorBookingState) _then) = __$VentorBookingStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime scheduledAt, VentorBookingStatus status, BookSessionFailureKind? failure, String errorMessage
});




}
/// @nodoc
class __$VentorBookingStateCopyWithImpl<$Res>
    implements _$VentorBookingStateCopyWith<$Res> {
  __$VentorBookingStateCopyWithImpl(this._self, this._then);

  final _VentorBookingState _self;
  final $Res Function(_VentorBookingState) _then;

/// Create a copy of VentorBookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scheduledAt = null,Object? status = null,Object? failure = freezed,Object? errorMessage = null,}) {
  return _then(_VentorBookingState(
scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VentorBookingStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as BookSessionFailureKind?,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
