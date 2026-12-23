part of 'ventor_booking_bloc.dart';

enum VentorBookingStatus { idle, submitting, success, failure }

@freezed
abstract class VentorBookingState with _$VentorBookingState {
  const factory VentorBookingState({
    required DateTime scheduledAt,
    @Default(VentorBookingStatus.idle) VentorBookingStatus status,
    BookSessionFailureKind? failure,
    @Default('') String errorMessage,
  }) = _VentorBookingState;
}
