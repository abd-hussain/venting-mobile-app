/// Media-layer abstraction so call logic can be tested without LiveKit.
abstract interface class CallTransport {
  /// Connects and publishes the microphone. Throws on failure.
  Future<void> connect({required String serverUrl, required String token});

  Future<void> setMicrophoneEnabled(bool enabled);

  Future<void> setSpeakerOn(bool on);

  /// Leaves the room. Safe to call more than once.
  Future<void> disconnect();

  /// Number of other people currently in the room.
  int get remoteCount;

  Stream<CallTransportEvent> get events;
}

enum CallTransportEvent {
  remoteJoined,
  remoteLeft,
  reconnecting,
  reconnected,

  /// The connection dropped and could not be restored.
  disconnected,
}
