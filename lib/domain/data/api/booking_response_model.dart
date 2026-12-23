import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:venting_mobile_app/domain/data/api/ventor_home_response_model.dart';

part 'booking_response_model.freezed.dart';
part 'booking_response_model.g.dart';

/// `GET /v1/listeners/{listenerId}/slots`
@freezed
abstract class ListenerSlotsResponseModel with _$ListenerSlotsResponseModel {
  const factory ListenerSlotsResponseModel({
    required String status,
    required ListenerSlotsData data,
  }) = _ListenerSlotsResponseModel;

  factory ListenerSlotsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ListenerSlotsResponseModelFromJson(json);
}

@freezed
abstract class ListenerSlotsData with _$ListenerSlotsData {
  const factory ListenerSlotsData({
    @Default(<ListenerSlotModel>[]) List<ListenerSlotModel> slots,
  }) = _ListenerSlotsData;

  factory ListenerSlotsData.fromJson(Map<String, dynamic> json) =>
      _$ListenerSlotsDataFromJson(json);
}

@freezed
abstract class ListenerSlotModel with _$ListenerSlotModel {
  const factory ListenerSlotModel({required String scheduled_at}) =
      _ListenerSlotModel;

  factory ListenerSlotModel.fromJson(Map<String, dynamic> json) =>
      _$ListenerSlotModelFromJson(json);
}

/// `POST /v1/sessions`
@freezed
abstract class BookSessionResponseModel with _$BookSessionResponseModel {
  const factory BookSessionResponseModel({
    required String status,
    required VentorHomeBookedSessionModel data,
  }) = _BookSessionResponseModel;

  factory BookSessionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BookSessionResponseModelFromJson(json);
}
