// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ListenerSlotsResponseModel _$ListenerSlotsResponseModelFromJson(
  Map<String, dynamic> json,
) => _ListenerSlotsResponseModel(
  status: json['status'] as String,
  data: ListenerSlotsData.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ListenerSlotsResponseModelToJson(
  _ListenerSlotsResponseModel instance,
) => <String, dynamic>{'status': instance.status, 'data': instance.data};

_ListenerSlotsData _$ListenerSlotsDataFromJson(Map<String, dynamic> json) =>
    _ListenerSlotsData(
      slots:
          (json['slots'] as List<dynamic>?)
              ?.map(
                (e) => ListenerSlotModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ListenerSlotModel>[],
    );

Map<String, dynamic> _$ListenerSlotsDataToJson(_ListenerSlotsData instance) =>
    <String, dynamic>{'slots': instance.slots};

_ListenerSlotModel _$ListenerSlotModelFromJson(Map<String, dynamic> json) =>
    _ListenerSlotModel(scheduled_at: json['scheduled_at'] as String);

Map<String, dynamic> _$ListenerSlotModelToJson(_ListenerSlotModel instance) =>
    <String, dynamic>{'scheduled_at': instance.scheduled_at};

_BookSessionResponseModel _$BookSessionResponseModelFromJson(
  Map<String, dynamic> json,
) => _BookSessionResponseModel(
  status: json['status'] as String,
  data: VentorHomeBookedSessionModel.fromJson(
    json['data'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$BookSessionResponseModelToJson(
  _BookSessionResponseModel instance,
) => <String, dynamic>{'status': instance.status, 'data': instance.data};
