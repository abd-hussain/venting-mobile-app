import 'dart:io';

import 'package:api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:preferences/preferences.dart';
import 'package:venting_mobile_app/config/app_config.dart';
import 'package:venting_mobile_app/di/di_container.dart';
import 'package:venting_mobile_app/domain/data/app/listener_registration_draft.dart';
import 'package:venting_mobile_app/domain/repository/api/listener/listener_register_repository.dart';
import 'package:venting_mobile_app/utils/registration_image.dart';

class _MockApiClient extends Mock implements ApiClientBase {}

class _MockPreferences extends Mock implements VentingPreferences {}

class _MockConfig extends Mock implements AppConfig {}

const _idPath = '/v1/listeners/identity-files/abc/identity_document';
const _selfiePath = '/v1/listeners/identity-files/abc/selfie';

void main() {
  setUp(() {
    final preferences = _MockPreferences();
    when(
      () => preferences.getValue(SavedConstants.accessToken, ''),
    ).thenReturn('user-token');
    final config = _MockConfig();
    when(() => config.baseUrl).thenReturn('https://api.example.com/');
    diContainer
      ..registerSingleton<VentingPreferences>(preferences)
      ..registerSingleton<AppConfig>(config);
  });

  tearDown(diContainer.reset);

  group('registrationImageProvider', () {
    test('loads a /v1/ path from the API with the user token', () {
      final provider = registrationImageProvider(_idPath)! as NetworkImage;

      expect(provider.url, 'https://api.example.com$_idPath');
      expect(provider.headers, {'Authorization': 'Bearer user-token'});
      expect(registrationPathIsRemote(_idPath), isTrue);
    });

    test('never sends the token to other hosts', () {
      final provider =
          registrationImageProvider('https://cdn.example.com/a.jpg')!
              as NetworkImage;

      expect(provider.headers, isNull);
    });

    test('keeps device files local', () {
      expect(registrationImageProvider('/data/user/a.jpg'), isA<FileImage>());
      expect(registrationPathIsRemote('/data/user/a.jpg'), isFalse);
    });
  });

  group('saveIdentityStep', () {
    late _MockApiClient apiClient;
    final response = TaskEither<Exception, HttpApiResponse<Object?>>.right(
      const HttpApiResponse<Object?>(
        data: <String, dynamic>{
          'status': 'success',
          'data': <String, dynamic>{},
        },
        statusCode: 200,
        statusMessage: 'OK',
      ),
    );

    setUp(() {
      apiClient = _MockApiClient();
      when(() => apiClient.get<Object?>(any())).thenAnswer((_) => response);
      when(
        () => apiClient.patch<Object?>(any(), data: any(named: 'data')),
      ).thenAnswer((_) => response);
    });

    test('uploads nothing when both photos are on the server', () async {
      final result = await ListenerRegisterRepository(apiClient)
          .saveIdentityStep(
            data: const ListenerRegistrationStep2Data(
              idImagePath: _idPath,
              selfieImagePath: _selfiePath,
            ),
          )
          .run();

      expect(result.isRight(), isTrue);
      verifyNever(
        () => apiClient.patch<Object?>(any(), data: any(named: 'data')),
      );
    });

    test('uploads only the retaken photo', () async {
      final directory = await Directory.systemTemp.createTemp('identity');
      addTearDown(() => directory.delete(recursive: true));
      final selfie = File('${directory.path}/selfie.jpg')
        ..writeAsBytesSync([1, 2, 3]);

      final result = await ListenerRegisterRepository(apiClient)
          .saveIdentityStep(
            data: ListenerRegistrationStep2Data(
              idImagePath: _idPath,
              selfieImagePath: selfie.path,
            ),
          )
          .run();

      expect(result.isRight(), isTrue);
      final formData =
          verify(
                () => apiClient.patch<Object?>(
                  any(),
                  data: captureAny(named: 'data'),
                ),
              ).captured.single
              as FormData;
      expect(formData.files.map((file) => file.key), ['selfie']);
    });
  });
}
