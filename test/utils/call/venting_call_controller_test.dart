import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:venting_mobile_app/utils/call/call_transport.dart';
import 'package:venting_mobile_app/utils/call/venting_call_controller.dart';

class _FakeTransport implements CallTransport {
  final _events = StreamController<CallTransportEvent>.broadcast();
  bool failConnect = false;
  int remotes = 0;
  bool? micEnabled;
  int disconnects = 0;

  @override
  Future<void> connect({
    required String serverUrl,
    required String token,
  }) async {
    if (failConnect) throw Exception('nope');
  }

  @override
  Future<void> disconnect() async => disconnects++;

  @override
  Stream<CallTransportEvent> get events => _events.stream;

  @override
  int get remoteCount => remotes;

  @override
  Future<void> setMicrophoneEnabled(bool enabled) async => micEnabled = enabled;

  @override
  Future<void> setSpeakerOn(bool on) async {}

  Future<void> emit(CallTransportEvent e, {int? remotesNow}) async {
    if (remotesNow != null) remotes = remotesNow;
    _events.add(e);
    await Future<void>.delayed(Duration.zero);
  }
}

const _tick = Duration(milliseconds: 10);

VentingCallController _controller(
  _FakeTransport t, {
  Duration max = const Duration(seconds: 60),
}) => VentingCallController(
  transport: t,
  maxDuration: max,
  otherReconnectGrace: const Duration(milliseconds: 60),
  tick: _tick,
);

void main() {
  test(
    'waits for the other person, then counts down only once both are in',
    () async {
      final t = _FakeTransport();
      final c = _controller(t);
      await c.start(serverUrl: 'wss://x', token: 'tok');
      expect(c.phase, CallPhase.waitingForOther);
      await Future<void>.delayed(_tick * 5);
      expect(
        c.remaining,
        const Duration(seconds: 60),
        reason: 'no countdown while alone',
      );

      await t.emit(CallTransportEvent.remoteJoined, remotesNow: 1);
      expect(c.phase, CallPhase.inCall);
      await Future<void>.delayed(_tick * 2 + const Duration(milliseconds: 5));
      expect(c.remaining, lessThan(const Duration(seconds: 60)));
      c.dispose();
    },
  );

  test('starts in call when the other person is already in the room', () async {
    final t = _FakeTransport()..remotes = 1;
    final c = _controller(t);
    await c.start(serverUrl: 'wss://x', token: 'tok');
    expect(c.phase, CallPhase.inCall);
    c.dispose();
  });

  test('ends with timeUp when the booked time runs out', () async {
    final t = _FakeTransport()..remotes = 1;
    final c = _controller(t, max: const Duration(seconds: 2));
    await c.start(serverUrl: 'wss://x', token: 'tok');
    await Future<void>.delayed(_tick * 5);
    expect(c.phase, CallPhase.ended);
    expect(c.endReason, CallEndReason.timeUp);
    expect(c.remaining, Duration.zero);
    expect(t.disconnects, 1);
  });

  test('other person drops and returns within the grace period', () async {
    final t = _FakeTransport()..remotes = 1;
    final c = _controller(t);
    await c.start(serverUrl: 'wss://x', token: 'tok');
    await t.emit(CallTransportEvent.remoteLeft, remotesNow: 0);
    expect(c.phase, CallPhase.otherReconnecting);
    await t.emit(CallTransportEvent.remoteJoined, remotesNow: 1);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(c.phase, CallPhase.inCall);
    c.dispose();
  });

  test('ends with otherLeft when they do not come back in time', () async {
    final t = _FakeTransport()..remotes = 1;
    final c = _controller(t);
    await c.start(serverUrl: 'wss://x', token: 'tok');
    await t.emit(CallTransportEvent.remoteLeft, remotesNow: 0);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(c.endReason, CallEndReason.otherLeft);
  });

  test('own reconnect, then connection lost', () async {
    final t = _FakeTransport()..remotes = 1;
    final c = _controller(t);
    await c.start(serverUrl: 'wss://x', token: 'tok');
    await t.emit(CallTransportEvent.reconnecting);
    expect(c.phase, CallPhase.reconnecting);
    await t.emit(CallTransportEvent.reconnected);
    expect(c.phase, CallPhase.inCall);
    await t.emit(CallTransportEvent.disconnected);
    expect(c.endReason, CallEndReason.connectionLost);
  });

  test(
    'connect failure and missing credentials end with failedToConnect',
    () async {
      final failing = _FakeTransport()..failConnect = true;
      final c1 = _controller(failing);
      await c1.start(serverUrl: 'wss://x', token: 'tok');
      expect(c1.endReason, CallEndReason.failedToConnect);

      final c2 = _controller(_FakeTransport());
      await c2.start(serverUrl: '', token: 'tok');
      expect(c2.endReason, CallEndReason.failedToConnect);
    },
  );

  test('mute toggles the microphone and hang up disconnects once', () async {
    final t = _FakeTransport()..remotes = 1;
    final c = _controller(t);
    await c.start(serverUrl: 'wss://x', token: 'tok');
    await c.toggleMute();
    expect(c.muted, isTrue);
    expect(t.micEnabled, isFalse);
    await c.hangUp();
    await c.hangUp();
    expect(c.endReason, CallEndReason.hungUp);
    expect(t.disconnects, 1);
  });
}
