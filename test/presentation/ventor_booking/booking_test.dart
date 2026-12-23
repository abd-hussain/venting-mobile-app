import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:mocktail/mocktail.dart';
import 'package:venting_mobile_app/domain/data/api/booking_response_model.dart';
import 'package:venting_mobile_app/domain/data/api/ventor_home_response_model.dart';
import 'package:venting_mobile_app/domain/data/api/ventor_sessions_response_model.dart';
import 'package:venting_mobile_app/domain/data/exceptions/main_api_exception.dart';
import 'package:venting_mobile_app/domain/repository/api/ventor/ventor_sessions_repository.dart';
import 'package:venting_mobile_app/domain/usecase/book_session_usecase.dart';
import 'package:venting_mobile_app/domain/usecase/get_listener_slots_usecase.dart';
import 'package:venting_mobile_app/l10n/gen/app_localizations.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_booking/ventor_booking_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_slots/ventor_slots_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/ventor_before_connecting_screen.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/ventor_session_time_sheet.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/ventor_sessions_models.dart';

class _MockRepository extends Mock implements VentorSessionsRepository {}

final _at = DateTime(2030, 1, 7, 10, 15);

VentorHomeBookedSessionModel _session() =>
    VentorHomeBookedSessionModel.fromJson({
      'id': 's1',
      'listener_id': 'l1',
      'listener_name': 'Lina',
      'duration_minutes': 30,
      'status': 'requested',
      'call_mode': 'voice',
      'speech_language': 'en',
      'amount_paid': 0,
      'voice_change_enabled': false,
      'scheduled_at': _at.toUtc().toIso8601String(),
    });

MainAPIException _error(int code) => MainAPIException(
  status: 'failed',
  type: 'test',
  code: code,
  message: 'server text',
);

const _listener = VentorFindListener(
  id: 'l1',
  name: 'Lina',
  avatarUrl: '',
  rating: 4.9,
  reviewCount: 1,
  sessionCount: 1,
  topics: ['Stress'],
  languages: ['en', 'ar'],
  gender: VentorListenerGender.female,
  ratePerMinute: 1,
  bio: '',
  helpWith: [],
  voicePreviewSeconds: 0,
  isOnline: true,
  isVerified: true,
  ratingBreakdown: {},
  country: 'UAE',
  city: 'Dubai',
  countryIsoCode: 'AE',
  lifeExperiences: [],
  boundaries: [],
  availability: VentorListenerAvailability(
    days: [],
    fromHour: '',
    toHour: '',
    timeZoneId: 'Asia/Dubai',
    sessionMinutes: [30],
  ),
);

void main() {
  late _MockRepository repository;

  setUpAll(() {
    registerFallbackValue(_at);
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  setUp(() => repository = _MockRepository());

  void stubBook(Either<Exception, BookSessionResponseModel> result) {
    when(
      () => repository.bookSession(
        listenerId: any(named: 'listenerId'),
        durationMinutes: any(named: 'durationMinutes'),
        scheduledAt: any(named: 'scheduledAt'),
        speechLanguage: any(named: 'speechLanguage'),
      ),
    ).thenAnswer((_) => TaskEither(() async => result));
  }

  void stubSessions(List<VentorHomeBookedSessionModel> items) {
    when(() => repository.getSessions(status: 'upcoming')).thenAnswer(
      (_) => TaskEither.right(
        VentorSessionsListResponseModel(
          status: 'success',
          data: VentorSessionsListData(items: items),
        ),
      ),
    );
  }

  void stubSlots(Either<Exception, List<DateTime>> result) {
    when(
      () => repository.getListenerSlots(
        listenerId: any(named: 'listenerId'),
        utcDate: any(named: 'utcDate'),
        durationMinutes: any(named: 'durationMinutes'),
      ),
    ).thenAnswer(
      (_) => TaskEither(
        () async => result.map(
          (slots) => ListenerSlotsResponseModel(
            status: 'success',
            data: ListenerSlotsData(
              slots: [
                for (final slot in slots)
                  ListenerSlotModel(
                    scheduled_at: slot.toUtc().toIso8601String(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BookSessionUsecase book() => BookSessionUsecase(repository);

  TaskEither<BookSessionFailure, Object> send() => book()(
    listenerId: 'l1',
    durationMinutes: 30,
    scheduledAt: _at,
    speechLanguage: 'en',
  );

  group('GetListenerSlotsUsecase', () {
    test('keeps the future times of the local day, sorted once', () async {
      stubSlots(
        right([
          DateTime(2030, 1, 7, 23, 45),
          DateTime(2030, 1, 7),
          DateTime(2030, 1, 7, 9),
          DateTime(2030, 1, 6, 23, 45),
          DateTime(2030, 1, 8),
        ]),
      );
      final usecase = GetListenerSlotsUsecase(
        repository,
        now: () => DateTime(2030, 1, 7, 8),
      );

      final result = await usecase(
        listenerId: 'l1',
        day: DateTime(2030, 1, 7),
        durationMinutes: 30,
      ).run();

      expect(result.toNullable(), [
        DateTime(2030, 1, 7, 9),
        DateTime(2030, 1, 7, 23, 45),
      ]);
    });
  });

  group('BookSessionUsecase', () {
    test('returns the new booking', () async {
      stubBook(
        right(BookSessionResponseModel(status: 'success', data: _session())),
      );
      expect((await send().run()).isRight(), isTrue);
    });

    test('409 without a matching booking means the time is taken', () async {
      stubBook(left(_error(409)));
      stubSessions([]);
      final result = await send().run();
      expect(
        result.getLeft().toNullable()?.kind,
        BookSessionFailureKind.slotTaken,
      );
    });

    test('a retry of a booking that went through succeeds', () async {
      stubBook(left(_error(409)));
      stubSessions([_session()]);
      expect((await send().run()).isRight(), isTrue);
    });

    test('a lost response that cannot be checked is unconfirmed', () async {
      stubBook(left(_error(-10)));
      when(
        () => repository.getSessions(status: 'upcoming'),
      ).thenAnswer((_) => TaskEither.left(_error(-10)));
      final result = await send().run();
      expect(
        result.getLeft().toNullable()?.kind,
        BookSessionFailureKind.unconfirmed,
      );
    });
  });

  group('screens', () {
    setUp(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('flutter.baseflow.com/permissions/methods'),
            // 1 is PermissionStatus.granted.
            (call) async => 1,
          );
    });

    Widget app(Locale locale, Widget home) => MaterialApp(
      locale: locale,
      localizationsDelegates: VentingMobLocalizations.localizationsDelegates,
      supportedLocales: VentingMobLocalizations.supportedLocales,
      home: home,
    );

    for (final locale in const [Locale('en'), Locale('ar')]) {
      final l10n = lookupVentingMobLocalizations(locale);

      testWidgets('time sheet: loading, empty, error and times ($locale)', (
        tester,
      ) async {
        final pending = Completer<Either<Exception, List<DateTime>>>();
        when(
          () => repository.getListenerSlots(
            listenerId: any(named: 'listenerId'),
            utcDate: any(named: 'utcDate'),
            durationMinutes: any(named: 'durationMinutes'),
          ),
        ).thenAnswer(
          (_) => TaskEither(
            () async => (await pending.future).map(
              (_) => const ListenerSlotsResponseModel(
                status: 'success',
                data: ListenerSlotsData(),
              ),
            ),
          ),
        );
        final bloc = VentorSlotsBloc(
          GetListenerSlotsUsecase(repository, now: () => DateTime(2030)),
          listenerId: 'l1',
          durationMinutes: 30,
          today: _at,
        )..add(const VentorSlotsEvent.refreshed());
        addTearDown(bloc.close);

        await tester.pumpWidget(
          app(
            locale,
            Scaffold(
              body: BlocProvider.value(
                value: bloc,
                child: const VentorSessionTimeSheet(),
              ),
            ),
          ),
        );
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);

        pending.complete(right([]));
        await tester.pumpAndSettle();
        expect(find.text(l10n.ventor_booking_no_times), findsOneWidget);

        stubSlots(left(_error(-10)));
        bloc.add(const VentorSlotsEvent.refreshed());
        await tester.pumpAndSettle();
        expect(find.text(l10n.ventor_booking_slots_error), findsOneWidget);

        stubSlots(right([_at]));
        await tester.tap(find.text(l10n.common_retry));
        await tester.pumpAndSettle();
        expect(
          find.text(DateFormat.jm(locale.toString()).format(_at)),
          findsOneWidget,
        );
      });

      testWidgets('checkout: sends, then shows the request ($locale)', (
        tester,
      ) async {
        stubBook(
          right(BookSessionResponseModel(status: 'success', data: _session())),
        );
        await _pumpCheckout(tester, app, locale, book());

        await tester.tap(find.text(l10n.ventor_booking_send_request));
        await tester.pumpAndSettle();

        expect(find.text(l10n.ventor_booking_sent_title), findsOneWidget);
        verify(
          () => repository.bookSession(
            listenerId: 'l1',
            durationMinutes: 30,
            scheduledAt: _at,
            speechLanguage: 'en',
          ),
        ).called(1);
      });

      testWidgets('checkout: offers another time when taken ($locale)', (
        tester,
      ) async {
        stubBook(left(_error(409)));
        stubSessions([]);
        await _pumpCheckout(tester, app, locale, book());

        await tester.tap(find.text(l10n.ventor_booking_send_request));
        await tester.pumpAndSettle();

        expect(find.text(l10n.ventor_booking_slot_taken), findsOneWidget);
        expect(find.text(l10n.ventor_booking_choose_another), findsOneWidget);
      });
    }
  });
}

Future<void> _pumpCheckout(
  WidgetTester tester,
  Widget Function(Locale, Widget) app,
  Locale locale,
  BookSessionUsecase usecase,
) async {
  final bloc = VentorBookingBloc(
    usecase,
    listenerId: 'l1',
    durationMinutes: 30,
    scheduledAt: _at,
  );
  addTearDown(bloc.close);
  await tester.pumpWidget(
    app(
      locale,
      BlocProvider.value(
        value: bloc,
        child: const VentorBeforeConnectingScreen(
          listener: _listener,
          durationMinutes: 30,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
