import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:venting_mobile_app/config/mvp_features.dart';
import 'package:venting_mobile_app/di/di_container.dart';
import 'package:venting_mobile_app/l10n/gen/app_localizations.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/bloc/listener_call_end/listener_call_end_bloc.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/listener_call_args.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/listener_call_rating_screen.dart';
import 'package:venting_mobile_app/presentation/home/listener/call/listener_call_report_bottom_sheet.dart';
import 'package:venting_mobile_app/presentation/home/listener/profile/listener_profile_theme.dart';
import 'package:venting_mobile_app/presentation/splash/widgets/splash_colors.dart';
import 'package:venting_mobile_app/utils/call/livekit_call_transport.dart';
import 'package:venting_mobile_app/utils/call/venting_call_controller.dart';

class ListenerCallScreen extends StatefulWidget {
  const ListenerCallScreen({super.key, required this.args});

  final ListenerCallArgs args;

  @override
  State<ListenerCallScreen> createState() => _ListenerCallScreenState();
}

class _ListenerCallScreenState extends State<ListenerCallScreen>
    with TickerProviderStateMixin {
  static const _overlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: Brightness.dark,
    statusBarIconBrightness: Brightness.light,
  );

  late final AnimationController _pulseController;
  late final ListenerCallEndBloc _endBloc;
  late final DateTime _startedAt;
  late final VentingCallController _call;
  bool _speakerOn = true;
  bool _frontCamera = true;

  @override
  void initState() {
    super.initState();
    _startedAt = DateTime.now();
    _endBloc = diContainer<ListenerCallEndBloc>();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
    final credentials = widget.args.callCredentials;
    _call = VentingCallController(
      transport: LiveKitCallTransport(),
      maxDuration: Duration(
        seconds:
            credentials?.maxDurationSeconds ?? widget.args.durationMinutes * 60,
      ),
    )..addListener(_onCallChanged);
    unawaited(_startCall());
  }

  Future<void> _startCall() async {
    final credentials = widget.args.callCredentials;
    await _call.start(
      serverUrl: credentials?.serverUrl ?? '',
      token: credentials?.callToken ?? '',
    );
    if (!_call.isEnded) await _call.setSpeakerOn(_speakerOn);
  }

  void _onCallChanged() {
    if (!mounted) return;
    setState(() {});
    if (!_call.isEnded) return;
    final l10n = VentingMobLocalizations.of(context);
    switch (_call.endReason) {
      case CallEndReason.failedToConnect:
        // The session stays open so the user can try joining again.
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.call_ended_failed)));
        Navigator.of(context).maybePop(false);
      case CallEndReason.timeUp:
      case CallEndReason.otherLeft:
      case CallEndReason.connectionLost:
        final message = switch (_call.endReason) {
          CallEndReason.timeUp => l10n.call_ended_time_up,
          CallEndReason.otherLeft => l10n.call_ended_other_left,
          _ => l10n.call_ended_connection_lost,
        };
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
        _requestEndCall();
      case CallEndReason.hungUp:
      case null:
        break;
    }
  }

  String? _statusLabel(VentingMobLocalizations l10n) {
    return switch (_call.phase) {
      CallPhase.connecting => l10n.call_status_connecting,
      CallPhase.waitingForOther => l10n.call_status_waiting,
      CallPhase.otherReconnecting => l10n.call_status_other_reconnecting,
      CallPhase.reconnecting => l10n.call_status_reconnecting,
      CallPhase.inCall || CallPhase.ended => null,
    };
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  int _elapsedSeconds() {
    final seconds = DateTime.now().difference(_startedAt).inSeconds;
    return seconds < 0 ? 0 : seconds;
  }

  void _requestEndCall() {
    if (_endBloc.state.isEnding || _endBloc.state.endSucceeded) return;
    unawaited(_call.hangUp());
    _endBloc.add(
      ListenerCallEndEvent.endRequested(
        sessionId: widget.args.sessionId,
        durationSeconds: _elapsedSeconds(),
      ),
    );
  }

  Future<void> _openRatingScreen() async {
    if (!mounted) return;
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ListenerCallRatingScreen(args: widget.args),
      ),
    );
  }

  Future<void> _onReportSession() async {
    final reason = await showListenerCallReportBottomSheet(
      context: context,
      sessionId: widget.args.sessionId,
    );
    if (!mounted || reason == null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          VentingMobLocalizations.of(context).listener_call_report_success,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _call
      ..removeListener(_onCallChanged)
      ..dispose();
    _pulseController.dispose();
    _endBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = VentingMobLocalizations.of(context);
    final args = widget.args;

    return BlocProvider.value(
      value: _endBloc,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: _overlayStyle,
        child: BlocConsumer<ListenerCallEndBloc, ListenerCallEndState>(
          listenWhen: (previous, current) =>
              previous.endSucceeded != current.endSucceeded,
          listener: (context, state) {
            if (!state.endSucceeded) return;
            if (state.errorMessage.isNotEmpty) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.errorMessage)));
            }
            _openRatingScreen();
          },
          builder: (context, endState) {
            return Scaffold(
              backgroundColor: SplashColors.backgroundBottom,
              body: SafeArea(
                child: Column(
                  children: [
                    _CallHeader(
                      name: args.ventorName,
                      avatarUrl: args.ventorAvatarUrl,
                      rating: args.ventorRating,
                      timerText: _formatDuration(_call.remaining),
                      endLabel: l10n.listener_call_end,
                      isEnding: endState.isEnding,
                      onEnd: endState.isEnding ? null : _requestEndCall,
                    ),
                    Expanded(
                      child: args.isVideoCall && MvpFeatures.video
                          ? _VideoCallBody(
                              remoteAvatarUrl: args.ventorAvatarUrl,
                              remoteName: args.ventorName,
                              frontCamera: _frontCamera,
                            )
                          : _AudioCallBody(
                              avatarUrl: args.ventorAvatarUrl,
                              name: args.ventorName,
                              pulseController: _pulseController,
                              statusLabel: _statusLabel(l10n),
                            ),
                    ),
                    _CallControls(
                      isVideoCall: args.isVideoCall && MvpFeatures.video,
                      muted: _call.muted,
                      speakerOn: _speakerOn,
                      muteLabel: l10n.listener_call_mute,
                      speakerLabel: l10n.listener_call_speaker,
                      flipLabel: l10n.listener_call_flip,
                      onToggleMute: endState.isEnding ? null : _call.toggleMute,
                      onToggleSpeaker: endState.isEnding
                          ? null
                          : () {
                              setState(() => _speakerOn = !_speakerOn);
                              unawaited(_call.setSpeakerOn(_speakerOn));
                            },
                      onFlipCamera: endState.isEnding
                          ? null
                          : () => setState(() => _frontCamera = !_frontCamera),
                    ),
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: endState.isEnding ? null : _onReportSession,
                      icon: const Icon(
                        Icons.flag_outlined,
                        size: 16,
                        color: ListenerProfileTheme.muted,
                      ),
                      label: Text(
                        l10n.listener_call_report_session,
                        style: GoogleFonts.inter(
                          color: ListenerProfileTheme.muted,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _CallHeader extends StatelessWidget {
  const _CallHeader({
    required this.name,
    required this.avatarUrl,
    required this.rating,
    required this.timerText,
    required this.endLabel,
    required this.isEnding,
    required this.onEnd,
  });

  final String name;
  final String? avatarUrl;
  final double rating;
  final String timerText;
  final String endLabel;
  final bool isEnding;
  final VoidCallback? onEnd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox(
              width: 40,
              height: 40,
              child: _avatarImage(avatarUrl, name, 18),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 14,
                      color: ListenerProfileTheme.gold,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      rating.toStringAsFixed(1),
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timerText,
                      style: GoogleFonts.inter(
                        color: ListenerProfileTheme.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onEnd,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              disabledBackgroundColor: const Color(
                0xFFEF4444,
              ).withValues(alpha: 0.5),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: isEnding
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text(
                    endLabel,
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

Widget _avatarImage(String? url, String name, double initialSize) {
  if (url != null && url.isNotEmpty) {
    return Image.network(url, fit: BoxFit.cover);
  }
  return ColoredBox(
    color: SplashColors.purpleMid.withValues(alpha: 0.35),
    child: Center(
      child: Text(
        name.isNotEmpty ? name[0].toUpperCase() : '?',
        style: GoogleFonts.inter(
          color: Colors.white,
          fontSize: initialSize,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}

class _AudioCallBody extends StatelessWidget {
  const _AudioCallBody({
    required this.avatarUrl,
    required this.name,
    required this.pulseController,
    this.statusLabel,
  });

  final String? avatarUrl;
  final String name;
  final AnimationController pulseController;
  final String? statusLabel;

  @override
  Widget build(BuildContext context) {
    final label = statusLabel;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _pulsingAvatar(),
        if (label != null) ...[
          const SizedBox(height: 16),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: ListenerProfileTheme.muted,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }

  Widget _pulsingAvatar() {
    return Center(
      child: SizedBox(
        width: 260,
        height: 260,
        child: Stack(
          alignment: Alignment.center,
          children: [
            for (var i = 0; i < 3; i++)
              AnimatedBuilder(
                animation: pulseController,
                builder: (context, child) {
                  final t = (pulseController.value + i * 0.33) % 1.0;
                  final scale = 0.85 + t * 0.45;
                  final opacity = (1 - t) * 0.35;
                  return Transform.scale(
                    scale: scale,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: SplashColors.purpleMid.withValues(
                            alpha: opacity,
                          ),
                          width: 2,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ClipOval(
              child: SizedBox(
                width: 180,
                height: 180,
                child: _avatarImage(avatarUrl, name, 48),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VideoCallBody extends StatelessWidget {
  const _VideoCallBody({
    required this.remoteAvatarUrl,
    required this.remoteName,
    required this.frontCamera,
  });

  final String? remoteAvatarUrl;
  final String remoteName;
  final bool frontCamera;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // TODO: Replace with remote WebRTC video stream.
        _avatarImage(remoteAvatarUrl, remoteName, 64),
        Container(color: Colors.black.withValues(alpha: 0.15)),
        Positioned(
          right: 16,
          bottom: 16,
          child: Container(
            width: 96,
            height: 136,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white24, width: 1.5),
              color: ListenerProfileTheme.cardFill,
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // TODO: Replace with local camera preview.
                ColoredBox(
                  color: SplashColors.purpleMid.withValues(alpha: 0.25),
                  child: Icon(
                    frontCamera
                        ? Icons.person_rounded
                        : Icons.camera_rear_rounded,
                    color: Colors.white54,
                    size: 40,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CallControls extends StatelessWidget {
  const _CallControls({
    required this.isVideoCall,
    required this.muted,
    required this.speakerOn,
    required this.muteLabel,
    required this.speakerLabel,
    required this.flipLabel,
    required this.onToggleMute,
    required this.onToggleSpeaker,
    required this.onFlipCamera,
  });

  final bool isVideoCall;
  final bool muted;
  final bool speakerOn;
  final String muteLabel;
  final String speakerLabel;
  final String flipLabel;
  final VoidCallback? onToggleMute;
  final VoidCallback? onToggleSpeaker;
  final VoidCallback? onFlipCamera;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _ControlButton(
            icon: muted ? Icons.mic_off_rounded : Icons.mic_rounded,
            label: muteLabel,
            active: muted,
            onTap: onToggleMute,
          ),
          _ControlButton(
            icon: isVideoCall
                ? Icons.flip_camera_ios_rounded
                : (speakerOn
                      ? Icons.volume_up_rounded
                      : Icons.volume_off_rounded),
            label: isVideoCall ? flipLabel : speakerLabel,
            active: isVideoCall ? false : !speakerOn,
            onTap: isVideoCall ? onFlipCamera : onToggleSpeaker,
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: active
              ? SplashColors.purpleMid.withValues(alpha: 0.35)
              : Colors.white.withValues(alpha: 0.08),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 56,
              height: 56,
              child: Icon(icon, color: Colors.white, size: 24),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.inter(
            color: ListenerProfileTheme.muted,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
