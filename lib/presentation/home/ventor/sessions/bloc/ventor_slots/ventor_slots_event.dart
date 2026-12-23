part of 'ventor_slots_bloc.dart';

@freezed
sealed class VentorSlotsEvent with _$VentorSlotsEvent {
  const factory VentorSlotsEvent.daySelected(DateTime day) = _DaySelected;

  /// First load, and retry.
  const factory VentorSlotsEvent.refreshed() = _Refreshed;
}
