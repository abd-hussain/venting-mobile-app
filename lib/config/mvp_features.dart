/// MVP scope switch (see MVP_PLAN.md, Phase 0).
///
/// Hides features that are not part of the MVP without deleting their code.
/// On by default; build with `--dart-define=MVP_MODE=false` to show everything.
abstract final class MvpFeatures {
  static const bool mvpMode = bool.fromEnvironment(
    'MVP_MODE',
    defaultValue: true,
  );

  /// Venter rewards tab, points, buy points, invites, reward discounts.
  static const bool rewards = !mvpMode;

  /// Promo codes at checkout.
  static const bool promoCodes = !mvpMode;

  /// Paid voice-change add-on at checkout.
  static const bool voiceChange = !mvpMode;

  /// Video calls (MVP is audio-only; join tokens allow the microphone only).
  static const bool video = !mvpMode;

  /// Listener hourly-rate tiers card.
  static const bool earningsTiers = !mvpMode;
}
