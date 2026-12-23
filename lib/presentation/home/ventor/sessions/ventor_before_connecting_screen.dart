import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';
import 'package:venting_mobile_app/di/di_container.dart';
import 'package:venting_mobile_app/domain/usecase/book_session_usecase.dart';
import 'package:venting_mobile_app/l10n/gen/app_localizations.dart';
import 'package:venting_mobile_app/presentation/home/ventor/profile/ventor_profile_theme.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_booking/ventor_booking_bloc.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/ventor_session_time_sheet.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/ventor_sessions_models.dart';
import 'package:venting_mobile_app/presentation/listener_registration/widgets/phone_country_picker.dart';
import 'package:venting_mobile_app/presentation/splash/widgets/splash_colors.dart';

Future<void> openVentorBeforeConnectingScreen({
  required BuildContext context,
  required VentorFindListener listener,
  required int durationMinutes,
  required DateTime scheduledAt,
}) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute(
      builder: (_) => BlocProvider(
        create: (_) => diContainer<VentorBookingBloc>(
          param1: (
            listenerId: listener.id,
            durationMinutes: durationMinutes,
            scheduledAt: scheduledAt,
          ),
        ),
        child: VentorBeforeConnectingScreen(
          listener: listener,
          durationMinutes: durationMinutes,
        ),
      ),
    ),
  );
}

/// Review and send a booking request. Needs a [VentorBookingBloc] above it.
class VentorBeforeConnectingScreen extends StatefulWidget {
  const VentorBeforeConnectingScreen({
    super.key,
    required this.listener,
    required this.durationMinutes,
  });

  final VentorFindListener listener;
  final int durationMinutes;

  @override
  State<VentorBeforeConnectingScreen> createState() =>
      _VentorBeforeConnectingScreenState();
}

class _VentorBeforeConnectingScreenState
    extends State<VentorBeforeConnectingScreen>
    with WidgetsBindingObserver {
  static const _overlayStyle = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: Brightness.dark,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: SplashColors.backgroundBottom,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  var _micGranted = false;
  String? _speechLanguage;

  /// Language ids offered for this call. The server takes ids, not names.
  late final List<String> _languages = {
    for (final language in widget.listener.languages)
      switch (language.trim().toLowerCase()) {
        'english' => 'en',
        'arabic' => 'ar',
        'french' => 'fr',
        final id => id,
      },
  }.toList();

  double get _sessionPrice =>
      widget.listener.priceForMinutes(widget.durationMinutes);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_languages.isNotEmpty) {
      _speechLanguage = _languages.first;
    }
    _refreshPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  Future<void> _refreshPermissions() async {
    final mic = await Permission.microphone.isGranted;
    if (!mounted) return;
    setState(() => _micGranted = mic);
  }

  Future<void> _requestMic() async {
    var status = await Permission.microphone.status;
    if (status.isPermanentlyDenied) {
      if (!mounted) return;
      final l10n = VentingMobLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.ventor_sessions_permission_settings)),
      );
      await openAppSettings();
      return;
    }
    if (!status.isGranted) {
      status = await Permission.microphone.request();
    }
    if (!mounted) return;
    setState(() => _micGranted = status.isGranted);
  }

  String _money(double value) => '\$${value.toStringAsFixed(2)}';

  String _countryFlag(String isoCode) {
    try {
      return countryFlagEmoji(IsoCode.values.byName(isoCode.toUpperCase()));
    } catch (_) {
      return '🏳️';
    }
  }

  /// [at] is already in the phone's time zone.
  String _timeSummary(DateTime at) {
    final locale = Localizations.localeOf(context).toString();
    return '${DateFormat.MMMEd(locale).format(at)} · '
        '${DateFormat.jm(locale).format(at)}';
  }

  String _languageLabel(VentingMobLocalizations l10n, String id) {
    return switch (id) {
      'en' => l10n.ventor_booking_language_en,
      'ar' => l10n.ventor_booking_language_ar,
      'fr' => l10n.ventor_booking_language_fr,
      _ => id,
    };
  }

  Future<void> _chooseAnotherTime() async {
    final bloc = context.read<VentorBookingBloc>();
    final scheduledAt = await showVentorSessionTimeSheet(
      context: context,
      listenerId: widget.listener.id,
      durationMinutes: widget.durationMinutes,
    );
    if (!mounted || scheduledAt == null) return;
    bloc.add(VentorBookingEvent.timeChanged(scheduledAt));
  }

  Future<void> _showRequestSent() async {
    final l10n = VentingMobLocalizations.of(context);
    final navigator = Navigator.of(context);
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => PopScope(
        canPop: false,
        child: AlertDialog(
          title: Text(l10n.ventor_booking_sent_title),
          content: Text(
            l10n.ventor_booking_sent_message(widget.listener.name),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.ventor_booking_sent_done),
            ),
          ],
        ),
      ),
    );
    navigator.popUntil((route) => route.isFirst);
  }

  String _failureMessage(
    VentingMobLocalizations l10n,
    VentorBookingState state,
  ) {
    return switch (state.failure) {
      BookSessionFailureKind.slotTaken => l10n.ventor_booking_slot_taken,
      BookSessionFailureKind.unconfirmed => l10n.ventor_booking_unconfirmed,
      _ =>
        state.errorMessage.isNotEmpty
            ? state.errorMessage
            : l10n.ventor_booking_failed,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VentorBookingBloc, VentorBookingState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == VentorBookingStatus.success,
      listener: (context, state) => _showRequestSent(),
      builder: _buildScreen,
    );
  }

  Widget _buildScreen(BuildContext context, VentorBookingState booking) {
    final l10n = VentingMobLocalizations.of(context);
    final listener = widget.listener;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _overlayStyle,
      child: Scaffold(
        backgroundColor: SplashColors.backgroundBottom,
        appBar: AppBar(
          backgroundColor: SplashColors.backgroundBottom,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            color: Colors.white,
          ),
          title: Text(
            l10n.ventor_sessions_confirm_title,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                  children: [
                    Text(
                      l10n.ventor_sessions_confirm_heading,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.ventor_sessions_confirm_subtitle,
                      style: GoogleFonts.inter(
                        color: VentorProfileTheme.muted,
                        fontSize: 13,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _SectionCard(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundImage: listener.avatarUrl.isEmpty
                                ? null
                                : NetworkImage(listener.avatarUrl),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        listener.name,
                                        style: GoogleFonts.inter(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    if (listener.isVerified) ...[
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.verified_rounded,
                                        size: 16,
                                        color: SplashColors.purpleMid,
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star_rounded,
                                      size: 14,
                                      color: VentorProfileTheme.gold,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      listener.rating.toStringAsFixed(1),
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        listener.topics.join(' · '),
                                        style: GoogleFonts.inter(
                                          color: VentorProfileTheme.muted,
                                          fontSize: 12,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${_countryFlag(listener.countryIsoCode)} '
                                  '${listener.country}'
                                  '${listener.city.isEmpty ? '' : ', ${listener.city}'}',
                                  style: GoogleFonts.inter(
                                    color: VentorProfileTheme.muted,
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _languages
                                      .map((id) => _languageLabel(l10n, id))
                                      .join(' · '),
                                  style: GoogleFonts.inter(
                                    color: VentorProfileTheme.muted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.ventor_sessions_confirm_summary_title,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 12),
                          _SummaryRow(
                            label: l10n.ventor_sessions_confirm_duration,
                            value: l10n.ventor_sessions_duration_minutes(
                              widget.durationMinutes,
                            ),
                          ),
                          _SummaryRow(
                            label: l10n.ventor_sessions_confirm_time,
                            value: _timeSummary(booking.scheduledAt),
                          ),
                          _SummaryRow(
                            label: l10n.ventor_sessions_confirm_session_price,
                            value: _money(_sessionPrice),
                            emphasize: true,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.ventor_sessions_permission_title,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _SectionCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            l10n.ventor_sessions_permission_note_voice,
                            style: GoogleFonts.inter(
                              color: VentorProfileTheme.muted,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(
                                Icons.mic_rounded,
                                color: _micGranted
                                    ? VentorProfileTheme.success
                                    : VentorProfileTheme.muted,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  l10n.ventor_sessions_permission_mic,
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              TextButton(
                                onPressed: _micGranted ? null : _requestMic,
                                child: Text(
                                  _micGranted
                                      ? l10n.ventor_sessions_permission_granted
                                      : l10n.ventor_sessions_permission_allow,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.ventor_sessions_speech_language_title,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.ventor_sessions_speech_language_subtitle(
                        listener.name,
                      ),
                      style: GoogleFonts.inter(
                        color: VentorProfileTheme.muted,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final language in _languages)
                          _LanguageChip(
                            label: _languageLabel(l10n, language),
                            selected: _speechLanguage == language,
                            onTap: () =>
                                setState(() => _speechLanguage = language),
                          ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      l10n.ventor_sessions_confirm_tips_title,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _SectionCard(
                      child: Column(
                        children: [
                          _TipRow(text: l10n.ventor_sessions_confirm_tip_quiet),
                          _TipRow(
                            text: l10n.ventor_sessions_confirm_tip_honest,
                          ),
                          _TipRow(
                            text: l10n.ventor_sessions_confirm_tip_boundaries,
                          ),
                          _TipRow(
                            text: l10n.ventor_sessions_confirm_tip_leave,
                            isLast: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              _buildBottomBar(context, l10n, booking),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar(
    BuildContext context,
    VentingMobLocalizations l10n,
    VentorBookingState booking,
  ) {
    final submitting = booking.status == VentorBookingStatus.submitting;
    final slotTaken = booking.failure == BookSessionFailureKind.slotTaken;
    final canSend =
        !submitting &&
        booking.status != VentorBookingStatus.success &&
        _micGranted &&
        _speechLanguage != null;
    final warning = GoogleFonts.inter(
      color: VentorProfileTheme.gold,
      fontSize: 13,
      fontWeight: FontWeight.w600,
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: SplashColors.backgroundBottom,
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (booking.status == VentorBookingStatus.failure)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Semantics(
                liveRegion: true,
                child: Text(_failureMessage(l10n, booking), style: warning),
              ),
            )
          else if (!_micGranted || _speechLanguage == null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                !_micGranted
                    ? l10n.ventor_sessions_permission_required_hint
                    : l10n.ventor_sessions_speech_language_required,
                style: warning,
              ),
            ),
          Text(
            l10n.ventor_booking_not_charged_note,
            style: GoogleFonts.inter(
              color: VentorProfileTheme.muted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 54,
            child: FilledButton(
              onPressed: slotTaken
                  ? _chooseAnotherTime
                  : canSend
                  ? () => context.read<VentorBookingBloc>().add(
                      VentorBookingEvent.submitted(
                        speechLanguage: _speechLanguage!,
                      ),
                    )
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: SplashColors.purpleMid,
                disabledBackgroundColor: SplashColors.purpleMid.withValues(
                  alpha: 0.45,
                ),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              child: submitting
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      slotTaken
                          ? l10n.ventor_booking_choose_another
                          : l10n.ventor_booking_send_request,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: VentorProfileTheme.cardFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VentorProfileTheme.cardBorder),
      ),
      child: child,
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.inter(
                color: VentorProfileTheme.muted,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: GoogleFonts.inter(
                color: emphasize ? SplashColors.purpleMid : Colors.white,
                fontSize: emphasize ? 15 : 13,
                fontWeight: emphasize ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? SplashColors.purpleMid : VentorProfileTheme.cardFill,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected
                  ? SplashColors.purpleMid
                  : VentorProfileTheme.cardBorder,
            ),
          ),
          child: Text(
            label,
            style: GoogleFonts.inter(
              color: selected ? Colors.white : VentorProfileTheme.muted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  const _TipRow({required this.text, this.isLast = false});

  final String text;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(
              Icons.lightbulb_outline_rounded,
              color: VentorProfileTheme.gold,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
