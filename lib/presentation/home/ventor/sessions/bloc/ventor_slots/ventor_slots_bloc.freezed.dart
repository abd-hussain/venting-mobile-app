// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ventor_slots_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VentorSlotsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorSlotsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VentorSlotsEvent()';
}


}

/// @nodoc
class $VentorSlotsEventCopyWith<$Res>  {
$VentorSlotsEventCopyWith(VentorSlotsEvent _, $Res Function(VentorSlotsEvent) __);
}


/// Adds pattern-matching-related methods to [VentorSlotsEvent].
extension VentorSlotsEventPatterns on VentorSlotsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _DaySelected value)?  daySelected,TResult Function( _Refreshed value)?  refreshed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DaySelected() when daySelected != null:
return daySelected(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _DaySelected value)  daySelected,required TResult Function( _Refreshed value)  refreshed,}){
final _that = this;
switch (_that) {
case _DaySelected():
return daySelected(_that);case _Refreshed():
return refreshed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _DaySelected value)?  daySelected,TResult? Function( _Refreshed value)?  refreshed,}){
final _that = this;
switch (_that) {
case _DaySelected() when daySelected != null:
return daySelected(_that);case _Refreshed() when refreshed != null:
return refreshed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime day)?  daySelected,TResult Function()?  refreshed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DaySelected() when daySelected != null:
return daySelected(_that.day);case _Refreshed() when refreshed != null:
return refreshed();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime day)  daySelected,required TResult Function()  refreshed,}) {final _that = this;
switch (_that) {
case _DaySelected():
return daySelected(_that.day);case _Refreshed():
return refreshed();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime day)?  daySelected,TResult? Function()?  refreshed,}) {final _that = this;
switch (_that) {
case _DaySelected() when daySelected != null:
return daySelected(_that.day);case _Refreshed() when refreshed != null:
return refreshed();case _:
  return null;

}
}

}

/// @nodoc


class _DaySelected implements VentorSlotsEvent {
  const _DaySelected(this.day);
  

 final  DateTime day;

/// Create a copy of VentorSlotsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DaySelectedCopyWith<_DaySelected> get copyWith => __$DaySelectedCopyWithImpl<_DaySelected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DaySelected&&(identical(other.day, day) || other.day == day));
}


@override
int get hashCode => Object.hash(runtimeType,day);

@override
String toString() {
  return 'VentorSlotsEvent.daySelected(day: $day)';
}


}

/// @nodoc
abstract mixin class _$DaySelectedCopyWith<$Res> implements $VentorSlotsEventCopyWith<$Res> {
  factory _$DaySelectedCopyWith(_DaySelected value, $Res Function(_DaySelected) _then) = __$DaySelectedCopyWithImpl;
@useResult
$Res call({
 DateTime day
});




}
/// @nodoc
class __$DaySelectedCopyWithImpl<$Res>
    implements _$DaySelectedCopyWith<$Res> {
  __$DaySelectedCopyWithImpl(this._self, this._then);

  final _DaySelected _self;
  final $Res Function(_DaySelected) _then;

/// Create a copy of VentorSlotsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? day = null,}) {
  return _then(_DaySelected(
null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _Refreshed implements VentorSlotsEvent {
  const _Refreshed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Refreshed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'VentorSlotsEvent.refreshed()';
}


}




/// @nodoc
mixin _$VentorSlotsState {

 DateTime get day; VentorSlotsStatus get status; List<DateTime> get slots;
/// Create a copy of VentorSlotsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VentorSlotsStateCopyWith<VentorSlotsState> get copyWith => _$VentorSlotsStateCopyWithImpl<VentorSlotsState>(this as VentorSlotsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VentorSlotsState&&(identical(other.day, day) || other.day == day)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.slots, slots));
}


@override
int get hashCode => Object.hash(runtimeType,day,status,const DeepCollectionEquality().hash(slots));

@override
String toString() {
  return 'VentorSlotsState(day: $day, status: $status, slots: $slots)';
}


}

/// @nodoc
abstract mixin class $VentorSlotsStateCopyWith<$Res>  {
  factory $VentorSlotsStateCopyWith(VentorSlotsState value, $Res Function(VentorSlotsState) _then) = _$VentorSlotsStateCopyWithImpl;
@useResult
$Res call({
 DateTime day, VentorSlotsStatus status, List<DateTime> slots
});




}
/// @nodoc
class _$VentorSlotsStateCopyWithImpl<$Res>
    implements $VentorSlotsStateCopyWith<$Res> {
  _$VentorSlotsStateCopyWithImpl(this._self, this._then);

  final VentorSlotsState _self;
  final $Res Function(VentorSlotsState) _then;

/// Create a copy of VentorSlotsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? status = null,Object? slots = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VentorSlotsStatus,slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<DateTime>,
  ));
}

}


/// Adds pattern-matching-related methods to [VentorSlotsState].
extension VentorSlotsStatePatterns on VentorSlotsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VentorSlotsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VentorSlotsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VentorSlotsState value)  $default,){
final _that = this;
switch (_that) {
case _VentorSlotsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VentorSlotsState value)?  $default,){
final _that = this;
switch (_that) {
case _VentorSlotsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime day,  VentorSlotsStatus status,  List<DateTime> slots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VentorSlotsState() when $default != null:
return $default(_that.day,_that.status,_that.slots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime day,  VentorSlotsStatus status,  List<DateTime> slots)  $default,) {final _that = this;
switch (_that) {
case _VentorSlotsState():
return $default(_that.day,_that.status,_that.slots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime day,  VentorSlotsStatus status,  List<DateTime> slots)?  $default,) {final _that = this;
switch (_that) {
case _VentorSlotsState() when $default != null:
return $default(_that.day,_that.status,_that.slots);case _:
  return null;

}
}

}

/// @nodoc


class _VentorSlotsState implements VentorSlotsState {
  const _VentorSlotsState({required this.day, this.status = VentorSlotsStatus.loading, final  List<DateTime> slots = const <DateTime>[]}): _slots = slots;
  

@override final  DateTime day;
@override@JsonKey() final  VentorSlotsStatus status;
 final  List<DateTime> _slots;
@override@JsonKey() List<DateTime> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}


/// Create a copy of VentorSlotsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VentorSlotsStateCopyWith<_VentorSlotsState> get copyWith => __$VentorSlotsStateCopyWithImpl<_VentorSlotsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VentorSlotsState&&(identical(other.day, day) || other.day == day)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._slots, _slots));
}


@override
int get hashCode => Object.hash(runtimeType,day,status,const DeepCollectionEquality().hash(_slots));

@override
String toString() {
  return 'VentorSlotsState(day: $day, status: $status, slots: $slots)';
}


}

/// @nodoc
abstract mixin class _$VentorSlotsStateCopyWith<$Res> implements $VentorSlotsStateCopyWith<$Res> {
  factory _$VentorSlotsStateCopyWith(_VentorSlotsState value, $Res Function(_VentorSlotsState) _then) = __$VentorSlotsStateCopyWithImpl;
@override @useResult
$Res call({
 DateTime day, VentorSlotsStatus status, List<DateTime> slots
});




}
/// @nodoc
class __$VentorSlotsStateCopyWithImpl<$Res>
    implements _$VentorSlotsStateCopyWith<$Res> {
  __$VentorSlotsStateCopyWithImpl(this._self, this._then);

  final _VentorSlotsState _self;
  final $Res Function(_VentorSlotsState) _then;

/// Create a copy of VentorSlotsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? status = null,Object? slots = null,}) {
  return _then(_VentorSlotsState(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as DateTime,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VentorSlotsStatus,slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<DateTime>,
  ));
}


}

// dart format on
