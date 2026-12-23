part of 'ventor_slots_bloc.dart';

enum VentorSlotsStatus { loading, ready, failure }

@freezed
abstract class VentorSlotsState with _$VentorSlotsState {
  const factory VentorSlotsState({
    required DateTime day,
    @Default(VentorSlotsStatus.loading) VentorSlotsStatus status,
    @Default(<DateTime>[]) List<DateTime> slots,
  }) = _VentorSlotsState;
}
