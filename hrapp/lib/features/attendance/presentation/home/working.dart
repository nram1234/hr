import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/today.dart';
import 'home_page.dart' show hhmm;

/// `HH:mm` of an instant on the tenant's wall clock; `—` when null.
String tenantHm(DateTime? instant, String? timeZone) {
  if (instant == null) return '—';
  final l = tenantLocal(instant, timeZone);
  return hhmm(l.hour * 60 + l.minute);
}

/// When the day should end: shift end for fixed shifts, else first check-in + required (8 h default).
DateTime? expectedOut(TodayContext today) {
  final firstIn = today.firstIn;
  final shift = today.shift;
  if (shift != null && !shift.flexible && shift.end != null) {
    final d = today.workDate;
    final crosses = shift.start != null && shift.end! <= shift.start!; // night shift ends the next day
    return tenantInstant(d.year, d.month, d.day + (crosses ? 1 : 0), shift.end! ~/ 60, shift.end! % 60, today.timeZone);
  }
  if (firstIn == null) return null;
  return firstIn.add(Duration(minutes: shift?.requiredMinutes ?? 480));
}

/// State 3 (`Home.dc.html`, working): worked time (ticks every minute), progress to the shift length,
/// check-out (→ Verify), shortcuts. After check-out the same card shows the day's totals.
class WorkingAction extends StatelessWidget {
  const WorkingAction({super.key, required this.today, required this.instant});

  final TodayContext today;

  /// Server-corrected now (an instant, not wall clock).
  final DateTime instant;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final done = today.phase == DayPhase.checkedOut;
    final worked = today.workedAt(instant);
    final length = today.shift?.lengthMinutes ?? 480;
    final pct = length <= 0 ? 0 : (worked * 100 / length).clamp(0, 100).round();
    final tz = today.timeZone;
    final right = [
      l.homeInAt(tenantHm(today.firstIn, tz)),
      if (done) l.homeOutAt(tenantHm(today.lastOut, tz)) else l.homeExpectedOut(tenantHm(expectedOut(today), tz)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: c.bgSurface,
            border: Border.all(color: c.border),
            borderRadius: BorderRadius.circular(HrRadius.webTile),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Semantics(
                      label: l.homeWorkedSemantics(worked ~/ 60, worked % 60),
                      excludeSemantics: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.homeWorkedToday, style: HrType.caption.copyWith(color: c.textSecondary)),
                          Text(
                            Fmt.hm(worked),
                            textDirection: TextDirection.ltr,
                            style: HrType.displayTime.copyWith(fontSize: 34, height: 1.2, color: c.textPrimary),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Text(
                    right.join('\n'),
                    textAlign: TextAlign.end,
                    style: HrType.caption.copyWith(color: c.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(HrRadius.full),
                child: LinearProgressIndicator(
                  value: pct / 100,
                  minHeight: 8,
                  backgroundColor: c.bgSunken,
                  color: c.primary,
                  semanticsLabel: l.homeDayProgress,
                  // Progress semantics need a plain number (0–100).
                  semanticsValue: '$pct',
                ),
              ),
              if (done) ...[
                const SizedBox(height: 14),
                Text(
                  l.homeDayDone,
                  textAlign: TextAlign.center,
                  style: HrType.body.copyWith(color: c.textSecondary),
                ),
              ] else ...[
                const SizedBox(height: 14),
                HrButton(label: l.homeCheckOut, onPressed: () => context.push('${Routes.verify}?type=out')),
              ],
            ],
          ),
        ),
        if (!done) ...[
          const SizedBox(height: HrSpace.s12),
          Row(
            children: [
              Expanded(
                child: _Shortcut(icon: Icons.assignment_outlined, color: c.primary, label: l.homeDailyReport),
              ),
              const SizedBox(width: HrSpace.s12),
              Expanded(
                child: _Shortcut(icon: Icons.free_breakfast_outlined, color: c.leave, label: l.homeStartBreak),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Daily report and breaks are Phase 2 (P2-M03): the tiles are in the design, the action says "soon".
class _Shortcut extends StatelessWidget {
  const _Shortcut({required this.icon, required this.color, required this.label});

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    void soon() => ScaffoldMessenger.maybeOf(context)
      ?..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.l10n.commonComingSoon)));
    return Material(
      color: c.bgSurface,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: c.border),
        borderRadius: BorderRadius.circular(HrRadius.webControl),
      ),
      child: InkWell(
        onTap: soon,
        borderRadius: BorderRadius.circular(HrRadius.webControl),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(label, style: HrType.bodyStrong.copyWith(fontSize: 14, color: c.textPrimary)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
