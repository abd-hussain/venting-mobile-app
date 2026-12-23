import 'package:fpdart/fpdart.dart';
import 'package:venting_mobile_app/domain/data/api/ventor_home_response_model.dart';
import 'package:venting_mobile_app/domain/data/app/ventor_home.dart';
import 'package:venting_mobile_app/domain/data/exceptions/main_api_exception.dart';
import 'package:venting_mobile_app/domain/repository/api/ventor/ventor_sessions_repository.dart';

enum BookSessionFailureKind {
  /// The time is no longer free.
  slotTaken,

  /// No answer from the server, and we could not check whether it booked.
  unconfirmed,

  other,
}

class BookSessionFailure {
  const BookSessionFailure(this.kind, this.error);

  final BookSessionFailureKind kind;
  final Exception error;
}

/// Sends a booking request (`POST /v1/sessions`).
///
/// A lost response or a repeated request can fail although the booking exists,
/// so those failures are checked against the ventor's sessions first.
class BookSessionUsecase {
  const BookSessionUsecase(this._repository);

  final VentorSessionsRepository _repository;

  TaskEither<BookSessionFailure, VentorBookedSessionData> call({
    required String listenerId,
    required int durationMinutes,
    required DateTime scheduledAt,
    required String speechLanguage,
  }) => TaskEither(() async {
    final result = await _repository
        .bookSession(
          listenerId: listenerId,
          durationMinutes: durationMinutes,
          scheduledAt: scheduledAt,
          speechLanguage: speechLanguage,
        )
        .run();

    return result.match((error) async {
      final code = error is MainAPIException ? error.code : -1;
      final conflict = code == 409;
      final noAnswer = code < 0 || code >= 500;
      if (!conflict && !noAnswer) {
        return left(BookSessionFailure(BookSessionFailureKind.other, error));
      }

      final sessions = await _repository.getSessions(status: 'upcoming').run();
      final booked = sessions.toNullable()?.data.items.where(
        (item) => _matches(item, listenerId, durationMinutes, scheduledAt),
      );
      if (booked != null && booked.isNotEmpty) {
        return right(ventorBookedSessionFromApi(booked.first));
      }

      final kind = conflict
          ? BookSessionFailureKind.slotTaken
          : booked == null
          ? BookSessionFailureKind.unconfirmed
          : BookSessionFailureKind.other;
      return left(BookSessionFailure(kind, error));
    }, (response) async => right(ventorBookedSessionFromApi(response.data)));
  });

  bool _matches(
    VentorHomeBookedSessionModel item,
    String listenerId,
    int durationMinutes,
    DateTime scheduledAt,
  ) {
    final at = DateTime.tryParse(item.scheduled_at ?? '');
    return item.listener_id == listenerId &&
        item.duration_minutes == durationMinutes &&
        at != null &&
        at.isAtSameMomentAs(scheduledAt);
  }
}
