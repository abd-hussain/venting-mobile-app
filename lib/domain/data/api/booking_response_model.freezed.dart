// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListenerSlotsResponseModel {

 String get status; ListenerSlotsData get data;
/// Create a copy of ListenerSlotsResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerSlotsResponseModelCopyWith<ListenerSlotsResponseModel> get copyWith => _$ListenerSlotsResponseModelCopyWithImpl<ListenerSlotsResponseModel>(this as ListenerSlotsResponseModel, _$identity);

  /// Serializes this ListenerSlotsResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerSlotsResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'ListenerSlotsResponseModel(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class $ListenerSlotsResponseModelCopyWith<$Res>  {
  factory $ListenerSlotsResponseModelCopyWith(ListenerSlotsResponseModel value, $Res Function(ListenerSlotsResponseModel) _then) = _$ListenerSlotsResponseModelCopyWithImpl;
@useResult
$Res call({
 String status, ListenerSlotsData data
});


$ListenerSlotsDataCopyWith<$Res> get data;

}
/// @nodoc
class _$ListenerSlotsResponseModelCopyWithImpl<$Res>
    implements $ListenerSlotsResponseModelCopyWith<$Res> {
  _$ListenerSlotsResponseModelCopyWithImpl(this._self, this._then);

  final ListenerSlotsResponseModel _self;
  final $Res Function(ListenerSlotsResponseModel) _then;

/// Create a copy of ListenerSlotsResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ListenerSlotsData,
  ));
}
/// Create a copy of ListenerSlotsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerSlotsDataCopyWith<$Res> get data {
  
  return $ListenerSlotsDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListenerSlotsResponseModel].
extension ListenerSlotsResponseModelPatterns on ListenerSlotsResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerSlotsResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerSlotsResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerSlotsResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ListenerSlotsResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerSlotsResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerSlotsResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  ListenerSlotsData data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerSlotsResponseModel() when $default != null:
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  ListenerSlotsData data)  $default,) {final _that = this;
switch (_that) {
case _ListenerSlotsResponseModel():
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  ListenerSlotsData data)?  $default,) {final _that = this;
switch (_that) {
case _ListenerSlotsResponseModel() when $default != null:
return $default(_that.status,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerSlotsResponseModel implements ListenerSlotsResponseModel {
  const _ListenerSlotsResponseModel({required this.status, required this.data});
  factory _ListenerSlotsResponseModel.fromJson(Map<String, dynamic> json) => _$ListenerSlotsResponseModelFromJson(json);

@override final  String status;
@override final  ListenerSlotsData data;

/// Create a copy of ListenerSlotsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerSlotsResponseModelCopyWith<_ListenerSlotsResponseModel> get copyWith => __$ListenerSlotsResponseModelCopyWithImpl<_ListenerSlotsResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerSlotsResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerSlotsResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'ListenerSlotsResponseModel(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class _$ListenerSlotsResponseModelCopyWith<$Res> implements $ListenerSlotsResponseModelCopyWith<$Res> {
  factory _$ListenerSlotsResponseModelCopyWith(_ListenerSlotsResponseModel value, $Res Function(_ListenerSlotsResponseModel) _then) = __$ListenerSlotsResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String status, ListenerSlotsData data
});


@override $ListenerSlotsDataCopyWith<$Res> get data;

}
/// @nodoc
class __$ListenerSlotsResponseModelCopyWithImpl<$Res>
    implements _$ListenerSlotsResponseModelCopyWith<$Res> {
  __$ListenerSlotsResponseModelCopyWithImpl(this._self, this._then);

  final _ListenerSlotsResponseModel _self;
  final $Res Function(_ListenerSlotsResponseModel) _then;

/// Create a copy of ListenerSlotsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = null,}) {
  return _then(_ListenerSlotsResponseModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as ListenerSlotsData,
  ));
}

/// Create a copy of ListenerSlotsResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListenerSlotsDataCopyWith<$Res> get data {
  
  return $ListenerSlotsDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$ListenerSlotsData {

 List<ListenerSlotModel> get slots;
/// Create a copy of ListenerSlotsData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerSlotsDataCopyWith<ListenerSlotsData> get copyWith => _$ListenerSlotsDataCopyWithImpl<ListenerSlotsData>(this as ListenerSlotsData, _$identity);

  /// Serializes this ListenerSlotsData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerSlotsData&&const DeepCollectionEquality().equals(other.slots, slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(slots));

@override
String toString() {
  return 'ListenerSlotsData(slots: $slots)';
}


}

/// @nodoc
abstract mixin class $ListenerSlotsDataCopyWith<$Res>  {
  factory $ListenerSlotsDataCopyWith(ListenerSlotsData value, $Res Function(ListenerSlotsData) _then) = _$ListenerSlotsDataCopyWithImpl;
@useResult
$Res call({
 List<ListenerSlotModel> slots
});




}
/// @nodoc
class _$ListenerSlotsDataCopyWithImpl<$Res>
    implements $ListenerSlotsDataCopyWith<$Res> {
  _$ListenerSlotsDataCopyWithImpl(this._self, this._then);

  final ListenerSlotsData _self;
  final $Res Function(ListenerSlotsData) _then;

/// Create a copy of ListenerSlotsData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? slots = null,}) {
  return _then(_self.copyWith(
slots: null == slots ? _self.slots : slots // ignore: cast_nullable_to_non_nullable
as List<ListenerSlotModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerSlotsData].
extension ListenerSlotsDataPatterns on ListenerSlotsData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerSlotsData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerSlotsData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerSlotsData value)  $default,){
final _that = this;
switch (_that) {
case _ListenerSlotsData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerSlotsData value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerSlotsData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ListenerSlotModel> slots)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerSlotsData() when $default != null:
return $default(_that.slots);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ListenerSlotModel> slots)  $default,) {final _that = this;
switch (_that) {
case _ListenerSlotsData():
return $default(_that.slots);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ListenerSlotModel> slots)?  $default,) {final _that = this;
switch (_that) {
case _ListenerSlotsData() when $default != null:
return $default(_that.slots);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerSlotsData implements ListenerSlotsData {
  const _ListenerSlotsData({final  List<ListenerSlotModel> slots = const <ListenerSlotModel>[]}): _slots = slots;
  factory _ListenerSlotsData.fromJson(Map<String, dynamic> json) => _$ListenerSlotsDataFromJson(json);

 final  List<ListenerSlotModel> _slots;
@override@JsonKey() List<ListenerSlotModel> get slots {
  if (_slots is EqualUnmodifiableListView) return _slots;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_slots);
}


/// Create a copy of ListenerSlotsData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerSlotsDataCopyWith<_ListenerSlotsData> get copyWith => __$ListenerSlotsDataCopyWithImpl<_ListenerSlotsData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerSlotsDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerSlotsData&&const DeepCollectionEquality().equals(other._slots, _slots));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_slots));

@override
String toString() {
  return 'ListenerSlotsData(slots: $slots)';
}


}

/// @nodoc
abstract mixin class _$ListenerSlotsDataCopyWith<$Res> implements $ListenerSlotsDataCopyWith<$Res> {
  factory _$ListenerSlotsDataCopyWith(_ListenerSlotsData value, $Res Function(_ListenerSlotsData) _then) = __$ListenerSlotsDataCopyWithImpl;
@override @useResult
$Res call({
 List<ListenerSlotModel> slots
});




}
/// @nodoc
class __$ListenerSlotsDataCopyWithImpl<$Res>
    implements _$ListenerSlotsDataCopyWith<$Res> {
  __$ListenerSlotsDataCopyWithImpl(this._self, this._then);

  final _ListenerSlotsData _self;
  final $Res Function(_ListenerSlotsData) _then;

/// Create a copy of ListenerSlotsData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? slots = null,}) {
  return _then(_ListenerSlotsData(
slots: null == slots ? _self._slots : slots // ignore: cast_nullable_to_non_nullable
as List<ListenerSlotModel>,
  ));
}


}


/// @nodoc
mixin _$ListenerSlotModel {

 String get scheduled_at;
/// Create a copy of ListenerSlotModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListenerSlotModelCopyWith<ListenerSlotModel> get copyWith => _$ListenerSlotModelCopyWithImpl<ListenerSlotModel>(this as ListenerSlotModel, _$identity);

  /// Serializes this ListenerSlotModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListenerSlotModel&&(identical(other.scheduled_at, scheduled_at) || other.scheduled_at == scheduled_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scheduled_at);

@override
String toString() {
  return 'ListenerSlotModel(scheduled_at: $scheduled_at)';
}


}

/// @nodoc
abstract mixin class $ListenerSlotModelCopyWith<$Res>  {
  factory $ListenerSlotModelCopyWith(ListenerSlotModel value, $Res Function(ListenerSlotModel) _then) = _$ListenerSlotModelCopyWithImpl;
@useResult
$Res call({
 String scheduled_at
});




}
/// @nodoc
class _$ListenerSlotModelCopyWithImpl<$Res>
    implements $ListenerSlotModelCopyWith<$Res> {
  _$ListenerSlotModelCopyWithImpl(this._self, this._then);

  final ListenerSlotModel _self;
  final $Res Function(ListenerSlotModel) _then;

/// Create a copy of ListenerSlotModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? scheduled_at = null,}) {
  return _then(_self.copyWith(
scheduled_at: null == scheduled_at ? _self.scheduled_at : scheduled_at // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ListenerSlotModel].
extension ListenerSlotModelPatterns on ListenerSlotModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListenerSlotModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListenerSlotModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListenerSlotModel value)  $default,){
final _that = this;
switch (_that) {
case _ListenerSlotModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListenerSlotModel value)?  $default,){
final _that = this;
switch (_that) {
case _ListenerSlotModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String scheduled_at)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListenerSlotModel() when $default != null:
return $default(_that.scheduled_at);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String scheduled_at)  $default,) {final _that = this;
switch (_that) {
case _ListenerSlotModel():
return $default(_that.scheduled_at);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String scheduled_at)?  $default,) {final _that = this;
switch (_that) {
case _ListenerSlotModel() when $default != null:
return $default(_that.scheduled_at);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListenerSlotModel implements ListenerSlotModel {
  const _ListenerSlotModel({required this.scheduled_at});
  factory _ListenerSlotModel.fromJson(Map<String, dynamic> json) => _$ListenerSlotModelFromJson(json);

@override final  String scheduled_at;

/// Create a copy of ListenerSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListenerSlotModelCopyWith<_ListenerSlotModel> get copyWith => __$ListenerSlotModelCopyWithImpl<_ListenerSlotModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListenerSlotModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListenerSlotModel&&(identical(other.scheduled_at, scheduled_at) || other.scheduled_at == scheduled_at));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,scheduled_at);

@override
String toString() {
  return 'ListenerSlotModel(scheduled_at: $scheduled_at)';
}


}

/// @nodoc
abstract mixin class _$ListenerSlotModelCopyWith<$Res> implements $ListenerSlotModelCopyWith<$Res> {
  factory _$ListenerSlotModelCopyWith(_ListenerSlotModel value, $Res Function(_ListenerSlotModel) _then) = __$ListenerSlotModelCopyWithImpl;
@override @useResult
$Res call({
 String scheduled_at
});




}
/// @nodoc
class __$ListenerSlotModelCopyWithImpl<$Res>
    implements _$ListenerSlotModelCopyWith<$Res> {
  __$ListenerSlotModelCopyWithImpl(this._self, this._then);

  final _ListenerSlotModel _self;
  final $Res Function(_ListenerSlotModel) _then;

/// Create a copy of ListenerSlotModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? scheduled_at = null,}) {
  return _then(_ListenerSlotModel(
scheduled_at: null == scheduled_at ? _self.scheduled_at : scheduled_at // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$BookSessionResponseModel {

 String get status; VentorHomeBookedSessionModel get data;
/// Create a copy of BookSessionResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookSessionResponseModelCopyWith<BookSessionResponseModel> get copyWith => _$BookSessionResponseModelCopyWithImpl<BookSessionResponseModel>(this as BookSessionResponseModel, _$identity);

  /// Serializes this BookSessionResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookSessionResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'BookSessionResponseModel(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class $BookSessionResponseModelCopyWith<$Res>  {
  factory $BookSessionResponseModelCopyWith(BookSessionResponseModel value, $Res Function(BookSessionResponseModel) _then) = _$BookSessionResponseModelCopyWithImpl;
@useResult
$Res call({
 String status, VentorHomeBookedSessionModel data
});


$VentorHomeBookedSessionModelCopyWith<$Res> get data;

}
/// @nodoc
class _$BookSessionResponseModelCopyWithImpl<$Res>
    implements $BookSessionResponseModelCopyWith<$Res> {
  _$BookSessionResponseModelCopyWithImpl(this._self, this._then);

  final BookSessionResponseModel _self;
  final $Res Function(BookSessionResponseModel) _then;

/// Create a copy of BookSessionResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? data = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VentorHomeBookedSessionModel,
  ));
}
/// Create a copy of BookSessionResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VentorHomeBookedSessionModelCopyWith<$Res> get data {
  
  return $VentorHomeBookedSessionModelCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookSessionResponseModel].
extension BookSessionResponseModelPatterns on BookSessionResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookSessionResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookSessionResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookSessionResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _BookSessionResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookSessionResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookSessionResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  VentorHomeBookedSessionModel data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookSessionResponseModel() when $default != null:
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  VentorHomeBookedSessionModel data)  $default,) {final _that = this;
switch (_that) {
case _BookSessionResponseModel():
return $default(_that.status,_that.data);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  VentorHomeBookedSessionModel data)?  $default,) {final _that = this;
switch (_that) {
case _BookSessionResponseModel() when $default != null:
return $default(_that.status,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookSessionResponseModel implements BookSessionResponseModel {
  const _BookSessionResponseModel({required this.status, required this.data});
  factory _BookSessionResponseModel.fromJson(Map<String, dynamic> json) => _$BookSessionResponseModelFromJson(json);

@override final  String status;
@override final  VentorHomeBookedSessionModel data;

/// Create a copy of BookSessionResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookSessionResponseModelCopyWith<_BookSessionResponseModel> get copyWith => __$BookSessionResponseModelCopyWithImpl<_BookSessionResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookSessionResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookSessionResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,data);

@override
String toString() {
  return 'BookSessionResponseModel(status: $status, data: $data)';
}


}

/// @nodoc
abstract mixin class _$BookSessionResponseModelCopyWith<$Res> implements $BookSessionResponseModelCopyWith<$Res> {
  factory _$BookSessionResponseModelCopyWith(_BookSessionResponseModel value, $Res Function(_BookSessionResponseModel) _then) = __$BookSessionResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String status, VentorHomeBookedSessionModel data
});


@override $VentorHomeBookedSessionModelCopyWith<$Res> get data;

}
/// @nodoc
class __$BookSessionResponseModelCopyWithImpl<$Res>
    implements _$BookSessionResponseModelCopyWith<$Res> {
  __$BookSessionResponseModelCopyWithImpl(this._self, this._then);

  final _BookSessionResponseModel _self;
  final $Res Function(_BookSessionResponseModel) _then;

/// Create a copy of BookSessionResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? data = null,}) {
  return _then(_BookSessionResponseModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as VentorHomeBookedSessionModel,
  ));
}

/// Create a copy of BookSessionResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VentorHomeBookedSessionModelCopyWith<$Res> get data {
  
  return $VentorHomeBookedSessionModelCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
