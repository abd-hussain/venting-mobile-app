import 'package:fpdart/fpdart.dart';
import 'package:venting_mobile_app/domain/repository/api/ventor/ventor_sessions_repository.dart';

/// Bookable start times for one day on the phone's calendar.
///
/// The server is asked per UTC date, and a local day can touch two of them.
class GetListenerSlotsUsecase {
  GetListenerSlotsUsecase(this._repository, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final VentorSessionsRepository _repository;
  final DateTime Function() _now;

  TaskEither<Exception, List<DateTime>> call({
    required String listenerId,
    required DateTime day,
    required int durationMinutes,
  }) {
    final start = DateTime(day.year, day.month, day.day);
    final end = DateTime(day.year, day.month, day.day + 1);
    final utcDates = <String>{
      _date(start.toUtc()),
      _date(end.subtract(const Duration(minutes: 1)).toUtc()),
    };

    return TaskEither(() async {
      final results = await Future.wait([
        for (final date in utcDates)
          _repository
              .getListenerSlots(
                listenerId: listenerId,
                utcDate: date,
                durationMinutes: durationMinutes,
              )
              .run(),
      ]);

      final now = _now();
      final slots = <DateTime>{};
      for (final result in results) {
        switch (result) {
          case Left(:final value):
            return left(value);
          case Right(:final value):
            for (final slot in value.data.slots) {
              final at = DateTime.tryParse(slot.scheduled_at)?.toLocal();
              if (at == null || at.isBefore(start) || !at.isBefore(end)) {
                continue;
              }
              if (at.isAfter(now)) slots.add(at);
            }
        }
      }
      return right(slots.toList()..sort());
    });
  }

  String _date(DateTime value) => value.toIso8601String().substring(0, 10);
}
