import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/enums.dart';
import '../theme/theme.dart';

/// Status = dot + word, never colour alone.
class HrStatusChip extends StatelessWidget {
  const HrStatusChip({super.key, required this.label, required this.tone});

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
        padding: const EdgeInsetsDirectional.only(start: 10, end: 12),
        decoration: BoxDecoration(color: t.bg, borderRadius: BorderRadius.circular(HrRadius.full)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 7, height: 7, decoration: BoxDecoration(color: t.dot, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Flexible(child: Text(label, style: HrType.label.copyWith(color: t.fg), overflow: TextOverflow.ellipsis, maxLines: 1)),
          ],
        ),
      ),
    );
  }
}

/// Semantic colour families from the tokens.
enum HrTone {
  ok, late, absent, leave, remote, field, neutral, brand;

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

  Color dot(HrColors c) => colors(c).dot;
}

/// Label + tone for the shared enums (one place, both apps).
extension DayStatusUi on DayStatus {
  HrTone get tone => switch (this) {
        DayStatus.present => HrTone.ok,
        DayStatus.late => HrTone.late,
        DayStatus.absent => HrTone.absent,
        DayStatus.leave || DayStatus.halfDay => HrTone.leave,
        DayStatus.remote => HrTone.remote,
        DayStatus.field => HrTone.field,
        DayStatus.holiday || DayStatus.weekend || DayStatus.pending || DayStatus.notYet => HrTone.neutral,
      };

  String label(AppLocalizations l) => switch (this) {
        DayStatus.present => l.statusPresent,
        DayStatus.late => l.statusLate,
        DayStatus.absent => l.statusAbsent,
        DayStatus.leave => l.statusLeave,
        DayStatus.halfDay => l.statusHalfDay,
        DayStatus.remote => l.statusRemote,
        DayStatus.field => l.statusField,
        DayStatus.holiday => l.statusHoliday,
        DayStatus.weekend => l.statusWeekend,
        DayStatus.pending || DayStatus.notYet => l.statusNotYet,
      };

  HrStatusChip chip(AppLocalizations l) => HrStatusChip(label: label(l), tone: tone);
}

extension RequestStatusUi on RequestStatus {
  HrTone get tone => switch (this) {
        RequestStatus.pendingManager => HrTone.neutral,
        RequestStatus.pendingHr => HrTone.late,
        RequestStatus.approved => HrTone.ok,
        RequestStatus.rejected => HrTone.absent,
        RequestStatus.cancelled => HrTone.neutral,
      };

  String label(AppLocalizations l) => switch (this) {
        RequestStatus.pendingManager => l.statusPendingManager,
        RequestStatus.pendingHr => l.statusPendingHr,
        RequestStatus.approved => l.statusApproved,
        RequestStatus.rejected => l.statusRequestRejected,
        RequestStatus.cancelled => l.statusCancelled,
      };

  HrStatusChip chip(AppLocalizations l) => HrStatusChip(label: label(l), tone: tone);
}

extension WorkTypeUi on WorkType {
  String label(AppLocalizations l) => switch (this) {
        WorkType.office => l.workTypeOffice,
        WorkType.remote => l.workTypeRemote,
        WorkType.field => l.workTypeField,
        WorkType.hybrid => l.workTypeHybrid,
      };
}

extension TenantStatusUi on TenantStatus {
  HrTone get tone => switch (this) {
        TenantStatus.active => HrTone.ok,
        TenantStatus.trial => HrTone.leave,
        TenantStatus.pastDue => HrTone.late,
        TenantStatus.suspended || TenantStatus.cancelled => HrTone.neutral,
      };

  String label(AppLocalizations l) => switch (this) {
        TenantStatus.active => l.saStatusActive,
        TenantStatus.trial => l.saStatusTrial,
        TenantStatus.pastDue => l.saStatusPastDue,
        TenantStatus.suspended => l.saStatusSuspended,
        TenantStatus.cancelled => l.saStatusCancelled,
      };
}
