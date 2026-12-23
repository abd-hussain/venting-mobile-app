import 'dart:async';

import 'package:livekit_client/livekit_client.dart';
import 'package:venting_mobile_app/utils/call/call_transport.dart';

/// Audio-only [CallTransport] backed by LiveKit.
///
/// LiveKit's default audio capture already enables echo cancellation,
/// noise suppression and auto gain control.
class LiveKitCallTransport implements CallTransport {
  final Room _room = Room();
  final _events = StreamController<CallTransportEvent>.broadcast();
  EventsListener<RoomEvent>? _listener;
  var _leaving = false;

  @override
  Stream<CallTransportEvent> get events => _events.stream;

  @override
  int get remoteCount => _room.remoteParticipants.length;

  @override
  Future<void> connect({
    required String serverUrl,
    required String token,
  }) async {
    _listener = _room.createListener()
      ..on<ParticipantConnectedEvent>(
        (_) => _emit(CallTransportEvent.remoteJoined),
      )
      ..on<ParticipantDisconnectedEvent>(
        (_) => _emit(CallTransportEvent.remoteLeft),
      )
      ..on<RoomReconnectingEvent>((_) => _emit(CallTransportEvent.reconnecting))
      ..on<RoomReconnectedEvent>((_) => _emit(CallTransportEvent.reconnected))
      ..on<RoomDisconnectedEvent>((_) {
        if (!_leaving) _emit(CallTransportEvent.disconnected);
      });
    await _room.connect(serverUrl, token);
    await _room.localParticipant?.setMicrophoneEnabled(true);
  }

  void _emit(CallTransportEvent event) {
    if (!_events.isClosed) _events.add(event);
  }

  @override
  Future<void> setMicrophoneEnabled(bool enabled) async {
    await _room.localParticipant?.setMicrophoneEnabled(enabled);
  }

  @override
  Future<void> setSpeakerOn(bool on) =>
      AudioManager.instance.setSpeakerOutputPreferred(on);

  @override
  Future<void> disconnect() async {
    if (_leaving) return;
    _leaving = true;
    await _listener?.dispose();
    await _room.disconnect();
    await _room.dispose();
    await _events.close();
  }
}
