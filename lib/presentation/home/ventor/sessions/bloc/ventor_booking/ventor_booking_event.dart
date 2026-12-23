part of 'ventor_booking_bloc.dart';

@freezed
sealed class VentorBookingEvent with _$VentorBookingEvent {
  const factory VentorBookingEvent.submitted({
    required String speechLanguage,
  }) = _Submitted;

  const factory VentorBookingEvent.timeChanged(DateTime scheduledAt) =
      _TimeChanged;
}
