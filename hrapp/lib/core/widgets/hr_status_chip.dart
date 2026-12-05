import 'package:flutter/material.dart';

import '../theme/theme.dart';

/// Semantic colour families from the tokens.
enum HrTone {
  ok,
  late,
  absent,
  leave,
  remote,
  field,
  neutral,
  brand;

  ({Color dot, Color bg, Color fg}) colors(HrColors c) => switch (this) {
    ok => (dot: c.present, bg: c.presentBg, fg: c.presentText),
    late => (dot: c.delay, bg: c.delayBg, fg: c.delayText),
    absent => (dot: c.absent, bg: c.absentBg, fg: c.absentText),
    leave => (dot: c.leave, bg: c.leaveBg, fg: c.leaveText),
    remote => (dot: c.remote, bg: c.remoteBg, fg: c.remoteText),
    field => (dot: c.field, bg: c.fieldBg, fg: c.fieldText),
    neutral => (dot: c.holiday, bg: c.holidayBg, fg: c.holidayText),
    brand => (dot: c.primary, bg: c.tint, fg: c.primary),
  };
}

extension AttendanceStatusTone on AttendanceStatus {
  HrTone get tone => switch (this) {
    AttendanceStatus.present => HrTone.ok,
    AttendanceStatus.delayed => HrTone.late,
    AttendanceStatus.absent => HrTone.absent,
    AttendanceStatus.leave || AttendanceStatus.halfDay => HrTone.leave,
    AttendanceStatus.remote => HrTone.remote,
    AttendanceStatus.field => HrTone.field,
    AttendanceStatus.holiday => HrTone.neutral,
  };

  String label(String lang) => lang == 'ar' ? labelAr : labelEn;
}

/// Status = dot + word, never colour alone (pill, 28 high, 13/600 — foundations board).
class HrStatusChip extends StatelessWidget {
  const HrStatusChip({super.key, required this.label, required this.tone});

  HrStatusChip.attendance(AttendanceStatus status, String lang, {super.key})
    : label = status.label(lang),
      tone = status.tone;

  final String label;
  final HrTone tone;

  @override
  Widget build(BuildContext context) {
    final t = tone.colors(context.hr);
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        height: HrSize.chip,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: HrSpace.s12),
        decoration: BoxDecoration(color: t.bg, borderRadius: BorderRadius.circular(HrRadius.full)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: t.dot, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: HrType.label.copyWith(color: t.fg, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
