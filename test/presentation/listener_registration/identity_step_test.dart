import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:preferences/preferences.dart';
import 'package:venting_mobile_app/config/app_config.dart';
import 'package:venting_mobile_app/di/di_container.dart';
import 'package:venting_mobile_app/l10n/gen/app_localizations.dart';
import 'package:venting_mobile_app/presentation/listener_registration/steps/listener_registration_step2_identity_verification.dart';

class _MockPreferences extends Mock implements VentingPreferences {}

class _MockConfig extends Mock implements AppConfig {}

void main() {
  setUp(() {
    final preferences = _MockPreferences();
    when(
      () => preferences.getValue(SavedConstants.accessToken, ''),
    ).thenReturn('user-token');
    final config = _MockConfig();
    when(() => config.baseUrl).thenReturn('https://api.example.com');
    diContainer
      ..registerSingleton<VentingPreferences>(preferences)
      ..registerSingleton<AppConfig>(config);
  });

  tearDown(diContainer.reset);

  for (final locale in const [Locale('en'), Locale('ar')]) {
    testWidgets('shows a fallback when saved photos fail ($locale)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          localizationsDelegates:
              VentingMobLocalizations.localizationsDelegates,
          supportedLocales: VentingMobLocalizations.supportedLocales,
          home: Scaffold(
            body: ListenerRegistrationStep2IdentityVerification(
              onContinue: (_) {},
              initialIdImagePath:
                  '/v1/listeners/identity-files/abc/identity_document',
              initialSelfieImagePath:
                  '/v1/listeners/identity-files/abc/selfie',
            ),
          ),
        ),
      );
      // Test HTTP requests answer 400, so both images fail.
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.broken_image_outlined), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });
  }
}
