import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:venting_mobile_app/utils/call/call_transport.dart';

enum CallPhase {
  connecting,
  waitingForOther,
  inCall,
  otherReconnecting,
  reconnecting,
  ended,
}

enum CallEndReason {
  hungUp,
  timeUp,
  otherLeft,
  connectionLost,
  failedToConnect,
}

/// Drives one voice call: connect, wait for the other person, count down the
/// booked time, tolerate short drops, and end.
///
/// The countdown starts the first time both people are in the room.
class VentingCallController extends ChangeNotifier {
  VentingCallController({
    required CallTransport transport,
    required Duration maxDuration,
    this.otherReconnectGrace = const Duration(seconds: 30),
    @visibleForTesting Duration tick = const Duration(seconds: 1),
  }) : _transport = transport,
       _remaining = maxDuration,
       _tick = tick;

  final CallTransport _transport;
  final Duration otherReconnectGrace;
  final Duration _tick;

  CallPhase _phase = CallPhase.connecting;
  CallEndReason? _endReason;
  Duration _remaining;
  bool _muted = false;
  StreamSubscription<CallTransportEvent>? _sub;
  Timer? _countdown;
  Timer? _graceTimer;

  CallPhase get phase => _phase;
  CallEndReason? get endReason => _endReason;
  Duration get remaining => _remaining;
  bool get muted => _muted;
  bool get isEnded => _phase == CallPhase.ended;

  Future<void> start({required String serverUrl, required String token}) async {
    if (serverUrl.isEmpty || token.isEmpty) {
      await _end(CallEndReason.failedToConnect);
      return;
    }
    _sub = _transport.events.listen(_onEvent);
    try {
      await _transport.connect(serverUrl: serverUrl, token: token);
    } on Object {
      await _end(CallEndReason.failedToConnect);
      return;
    }
    if (isEnded) return;
    if (_transport.remoteCount > 0) {
      _enterInCall();
    } else {
      _setPhase(CallPhase.waitingForOther);
    }
  }

  void _onEvent(CallTransportEvent event) {
    if (isEnded) return;
    switch (event) {
      case CallTransportEvent.remoteJoined:
        _graceTimer?.cancel();
        _enterInCall();
      case CallTransportEvent.remoteLeft:
        if (_transport.remoteCount > 0) return;
        if (_countdown == null) {
          _setPhase(CallPhase.waitingForOther);
          return;
        }
        _setPhase(CallPhase.otherReconnecting);
        _graceTimer?.cancel();
        _graceTimer = Timer(
          otherReconnectGrace,
          () => _end(CallEndReason.otherLeft),
        );
      case CallTransportEvent.reconnecting:
        _setPhase(CallPhase.reconnecting);
      case CallTransportEvent.reconnected:
        if (_transport.remoteCount > 0) {
          _enterInCall();
        } else {
          _setPhase(
            _countdown == null
                ? CallPhase.waitingForOther
                : CallPhase.otherReconnecting,
          );
        }
      case CallTransportEvent.disconnected:
        _end(CallEndReason.connectionLost);
    }
  }

  void _enterInCall() {
    _setPhase(CallPhase.inCall);
    _countdown ??= Timer.periodic(_tick, (_) {
      if (isEnded) return;
      _remaining -= const Duration(seconds: 1);
      if (_remaining <= Duration.zero) {
        _remaining = Duration.zero;
        _end(CallEndReason.timeUp);
        return;
      }
      notifyListeners();
    });
  }

  Future<void> toggleMute() async {
    if (isEnded) return;
    _muted = !_muted;
    notifyListeners();
    await _transport.setMicrophoneEnabled(!_muted);
  }

  Future<void> setSpeakerOn(bool on) => _transport.setSpeakerOn(on);

  Future<void> hangUp() => _end(CallEndReason.hungUp);

  void _setPhase(CallPhase phase) {
    if (_phase == phase) return;
    _phase = phase;
    notifyListeners();
  }

  Future<void> _end(CallEndReason reason) async {
    if (isEnded) return;
    _endReason = reason;
    _countdown?.cancel();
    _graceTimer?.cancel();
    _setPhase(CallPhase.ended);
    await _sub?.cancel();
    await _transport.disconnect();
  }

  @override
  void dispose() {
    _countdown?.cancel();
    _graceTimer?.cancel();
    _sub?.cancel();
    if (!isEnded) unawaited(_transport.disconnect());
    super.dispose();
  }
}
