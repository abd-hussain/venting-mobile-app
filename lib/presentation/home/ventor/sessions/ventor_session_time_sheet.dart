import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:venting_mobile_app/di/di_container.dart';
import 'package:venting_mobile_app/l10n/gen/app_localizations.dart';
import 'package:venting_mobile_app/presentation/home/ventor/profile/ventor_profile_theme.dart';
import 'package:venting_mobile_app/presentation/home/ventor/sessions/bloc/ventor_slots/ventor_slots_bloc.dart';
import 'package:venting_mobile_app/presentation/splash/widgets/splash_colors.dart';

/// Returns the chosen start in the phone's time zone, or null when dismissed.
Future<DateTime?> showVentorSessionTimeSheet({
  required BuildContext context,
  required String listenerId,
  required int durationMinutes,
}) {
  return showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => BlocProvider(
      create: (_) => diContainer<VentorSlotsBloc>(
        param1: listenerId,
        param2: durationMinutes,
      )..add(const VentorSlotsEvent.refreshed()),
      child: const VentorSessionTimeSheet(),
    ),
  );
}

/// Day and time picker fed by the server. Needs a [VentorSlotsBloc] above it.
class VentorSessionTimeSheet extends StatefulWidget {
  const VentorSessionTimeSheet({super.key});

  static const daysAhead = 14;

  @override
  State<VentorSessionTimeSheet> createState() => _VentorSessionTimeSheetState();
}

class _VentorSessionTimeSheetState extends State<VentorSessionTimeSheet> {
  static const _sheetFill = Color(0xFF1C1826);

  late final DateTime _firstDay = context.read<VentorSlotsBloc>().state.day;
  DateTime? _selected;

  @override
  Widget build(BuildContext context) {
    final l10n = VentingMobLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final media = MediaQuery.of(context);
    final muted = GoogleFonts.inter(
      color: VentorProfileTheme.muted,
      fontSize: 13,
    );

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        bottom: media.padding.bottom + 12,
      ),
      child: Container(
        constraints: BoxConstraints(maxHeight: media.size.height * 0.75),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: VentorProfileTheme.cardBorder),
        ),
        child: Material(
          color: _sheetFill,
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            child: BlocBuilder<VentorSlotsBloc, VentorSlotsState>(
              builder: (context, state) {
                // A refreshed list may no longer hold the earlier choice.
                final selected = state.slots.contains(_selected)
                    ? _selected
                    : null;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.ventor_booking_choose_time,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.ventor_booking_time_zone_note(
                        DateTime.now().timeZoneName,
                      ),
                      style: muted,
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (
                            var i = 0;
                            i < VentorSessionTimeSheet.daysAhead;
                            i++
                          )
                            _dayChip(
                              DateTime(
                                _firstDay.year,
                                _firstDay.month,
                                _firstDay.day + i,
                              ),
                              state.day,
                              locale,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Flexible(
                      child: SingleChildScrollView(
                        child: switch (state.status) {
                          VentorSlotsStatus.loading => const Padding(
                            padding: EdgeInsets.all(24),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                          VentorSlotsStatus.failure => Column(
                            children: [
                              Text(
                                l10n.ventor_booking_slots_error,
                                style: muted,
                              ),
                              TextButton(
                                onPressed: () => context
                                    .read<VentorSlotsBloc>()
                                    .add(const VentorSlotsEvent.refreshed()),
                                child: Text(l10n.common_retry),
                              ),
                            ],
                          ),
                          VentorSlotsStatus.ready when state.slots.isEmpty =>
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                l10n.ventor_booking_no_times,
                                textAlign: TextAlign.center,
                                style: muted,
                              ),
                            ),
                          VentorSlotsStatus.ready => Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final slot in state.slots)
                                ChoiceChip(
                                  label: Text(
                                    DateFormat.jm(locale).format(slot),
                                  ),
                                  selected: slot == selected,
                                  onSelected: (_) =>
                                      setState(() => _selected = slot),
                                ),
                            ],
                          ),
                        },
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton(
                      onPressed: selected == null
                          ? null
                          : () => Navigator.of(context).pop(selected),
                      style: FilledButton.styleFrom(
                        backgroundColor: SplashColors.purpleMid,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(50),
                      ),
                      child: Text(l10n.ventor_sessions_continue),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _dayChip(DateTime day, DateTime selectedDay, String locale) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: ChoiceChip(
        label: Text(DateFormat.MMMEd(locale).format(day)),
        selected: day == selectedDay,
        onSelected: (_) {
          setState(() => _selected = null);
          context.read<VentorSlotsBloc>().add(
            VentorSlotsEvent.daySelected(day),
          );
        },
      ),
    );
  }
}
