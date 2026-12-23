import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:logger_manager/logger_manager.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_slots_usecase.dart';

part 'ventor_slots_bloc.freezed.dart';
part 'ventor_slots_event.dart';
part 'ventor_slots_state.dart';

class VentorSlotsBloc extends Bloc<VentorSlotsEvent, VentorSlotsState> {
  VentorSlotsBloc(
    this._getListenerSlotsUsecase, {
    required this.listenerId,
    required this.durationMinutes,
    DateTime? today,
  }) : super(VentorSlotsState(day: _dateOnly(today ?? DateTime.now()))) {
    on<_DaySelected>((event, emit) => _load(event.day, emit));
    on<_Refreshed>((event, emit) => _load(state.day, emit));
  }

  final GetListenerSlotsUsecase _getListenerSlotsUsecase;
  final String listenerId;
  final int durationMinutes;
  var _request = 0;

  static DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  Future<void> _load(DateTime day, Emitter<VentorSlotsState> emit) async {
    final request = ++_request;
    emit(VentorSlotsState(day: day));

    final result = await _getListenerSlotsUsecase(
      listenerId: listenerId,
      day: day,
      durationMinutes: durationMinutes,
    ).run();
    // A newer day was picked while this one was loading.
    if (emit.isDone || request != _request) return;

    result.match(
      (error) {
        LoggerManagerBase.logErrorMessage(
          error: error,
          message: 'VentorSlotsBloc: load failed',
        );
        emit(state.copyWith(status: VentorSlotsStatus.failure));
      },
      (slots) => emit(
        state.copyWith(status: VentorSlotsStatus.ready, slots: slots),
      ),
    );
  }
}
