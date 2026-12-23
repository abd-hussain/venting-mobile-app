import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger_manager/logger_manager.dart';
import 'package:venting_mobile_app/domain/data/exceptions/main_api_exception.dart';
import 'package:venting_mobile_app/domain/usecase/book_session_usecase.dart';

part 'ventor_booking_bloc.freezed.dart';
part 'ventor_booking_event.dart';
part 'ventor_booking_state.dart';

class VentorBookingBloc extends Bloc<VentorBookingEvent, VentorBookingState> {
  VentorBookingBloc(
    this._bookSessionUsecase, {
    required this.listenerId,
    required this.durationMinutes,
    required DateTime scheduledAt,
  }) : super(VentorBookingState(scheduledAt: scheduledAt)) {
    on<_Submitted>(_onSubmitted);
    on<_TimeChanged>(
      (event, emit) =>
          emit(VentorBookingState(scheduledAt: event.scheduledAt)),
    );
  }

  final BookSessionUsecase _bookSessionUsecase;
  final String listenerId;
  final int durationMinutes;

  Future<void> _onSubmitted(
    _Submitted event,
    Emitter<VentorBookingState> emit,
  ) async {
    // Events run concurrently: this stops a double tap booking twice.
    if (state.status == VentorBookingStatus.submitting ||
        state.status == VentorBookingStatus.success) {
      return;
    }
    emit(
      VentorBookingState(
        scheduledAt: state.scheduledAt,
        status: VentorBookingStatus.submitting,
      ),
    );

    final result = await _bookSessionUsecase(
      listenerId: listenerId,
      durationMinutes: durationMinutes,
      scheduledAt: state.scheduledAt,
      speechLanguage: event.speechLanguage,
    ).run();
    if (emit.isDone) return;

    result.match(
      (failure) {
        final error = failure.error;
        LoggerManagerBase.logErrorMessage(
          error: error,
          message: 'VentorBookingBloc: booking failed (${failure.kind.name})',
        );
        emit(
          state.copyWith(
            status: VentorBookingStatus.failure,
            failure: failure.kind,
            // Only the server's own wording is safe to show.
            errorMessage:
                error is MainAPIException && error.localizedMessage != null
                ? error.getLocalizedMessage()
                : '',
          ),
        );
      },
      (_) => emit(state.copyWith(status: VentorBookingStatus.success)),
    );
  }
}
