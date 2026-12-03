import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../../app/routes.dart';
import '../../../core/data/reference_data.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../employees/presentation/profile/profile_tabs.dart' show methodLabel;
import '../data/live_attendance.dart';
import 'attendance_tabs.dart';

/// الحضور — LiveAttendance (design: LiveAttendance.dc.html). ?tab=live|monthly|regularizations|exceptions&site=
class AttendancePage extends ConsumerWidget {
  const AttendancePage({super.key, this.tab = 'live', this.siteId});
  final String tab;
  final String? siteId;

  static const tabs = ['live', 'monthly', 'regularizations', 'exceptions'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.lang;
    final index = tabs.indexOf(tab).clamp(0, tabs.length - 1);
    void go(int i, {String? site}) {
      final q = {if (i > 0) 'tab': tabs[i], 'site': ?site};
      context.go(Uri(path: Routes.attendance, queryParameters: q.isEmpty ? null : q).toString());
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      HrPageHeader(title: l.attendanceTitle, subtitle: l.attendanceLiveSubtitle(Fmt.dayDate(DateTime.now(), lang))),
      const SizedBox(height: HrSpace.s16),
      HrTabs(
        labels: [l.attendanceTabLive, l.attendanceTabMonthly, l.attendanceTabRegularizations, l.attendanceTabExceptions],
        index: index,
        onChanged: go,
      ),
      const SizedBox(height: HrSpace.s20),
      switch (tabs[index]) {
        'monthly' => const MonthlyLogTab(),
        'regularizations' => const RegularizationsTab(),
        'exceptions' => const ExceptionsTab(),
        _ => LiveTab(siteId: siteId, onSite: (s) => go(0, site: s)),
      },
    ]);
  }
}

/// Colour + chip for an event on the board/feed.
({HrTone tone, String label}) eventTone(AppLocalizations l, AttendanceEvent e, DayStatus? day) {
  if (e.result == EventResult.rejected) return (tone: HrTone.absent, label: l.statusRejected);
  if (e.result == EventResult.pendingException) return (tone: HrTone.absent, label: l.statusOutOfZone);
  if (e.uploadedLate) return (tone: HrTone.neutral, label: l.statusLateUpload);
  if (e.siteId == null) return (tone: HrTone.remote, label: l.statusRemote);
  if (e.kind == 'in' && day == DayStatus.late) return (tone: HrTone.late, label: l.statusLate);
  return (tone: HrTone.ok, label: l.statusOnTime);
}

class LiveTab extends ConsumerWidget {
  const LiveTab({super.key, this.siteId, required this.onSite});
  final String? siteId;
  final ValueChanged<String?> onSite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final board = ref.watch(liveBoardProvider);
    return HrAsync(
      value: board,
      onRetry: () => ref.invalidate(liveBoardProvider),
      data: (b) => LayoutBuilder(builder: (context, box) {
        final map = LiveMapCard(board: b, siteId: siteId, onSite: onSite);
        final feed = LiveFeedCard(board: b);
        if (box.maxWidth < 1000) return Column(children: [map, const SizedBox(height: HrSpace.s20), feed]);
        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(flex: 2, child: map),
          const SizedBox(width: HrSpace.s20),
          Expanded(child: feed),
        ]);
      }),
    );
  }
}

class LiveMapCard extends ConsumerWidget {
  const LiveMapCard({super.key, required this.board, this.siteId, required this.onSite});
  final LiveBoard board;
  final String? siteId;
  final ValueChanged<String?> onSite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final sites = ref.watch(sitesProvider).value ?? const <Site>[];
    final site = sites.where((s) => s.id == siteId).firstOrNull ?? sites.where((s) => s.kind == SiteKind.branch).firstOrNull ?? sites.firstOrNull;
    final latestByEmployee = <String, AttendanceEvent>{};
    for (final e in board.events.where((e) => e.kind == 'in')) {
      latestByEmployee.putIfAbsent(e.employeeId, () => e);
    }
    final points = [
      for (final e in latestByEmployee.values)
        if (board.locations[e.id] case final loc?)
          HrMapPoint(
            at: LatLng(loc.lat, loc.lng),
            color: eventTone(l, e, board.dayStatus[e.employeeId]).tone.dot(c),
            tooltip: '${Fmt.time(e.serverTime, lang)} · ${eventTone(l, e, board.dayStatus[e.employeeId]).label}',
          ),
    ];
    return HrCard(
      title: site == null ? l.attendanceFeed : l.attendanceCircleLabel(pickName(lang, site.nameAr, site.nameEn), Fmt.number(site.radiusM, lang)),
      trailing: HrFilterDropdown<String>(
        allLabel: site == null ? l.commonAllBranches : pickName(lang, site.nameAr, site.nameEn),
        items: [for (final s in sites) (s.id, pickName(lang, s.nameAr, s.nameEn))],
        value: site?.id,
        onChanged: onSite,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(
          height: 420,
          child: site == null
              ? const HrEmpty()
              : HrMap(
                  key: ValueKey(site.id),
                  center: LatLng(site.lat, site.lng),
                  zoom: 17,
                  circles: [HrMapCircle(center: LatLng(site.lat, site.lng), radiusM: site.radiusM.toDouble())],
                  points: points,
                  semanticLabel: l.attendanceMapA11y,
                ),
        ),
        const SizedBox(height: HrSpace.s12),
        Wrap(spacing: HrSpace.s16, runSpacing: HrSpace.s8, children: [
          _legend(c.present, l.statusOnTime),
          _legend(c.delay, l.statusLate),
          _legend(c.absent, l.attendanceLegendOutRejected),
          _legend(c.remote, l.statusRemote),
        ]),
        const SizedBox(height: HrSpace.s8),
        Text(l.attendanceMapPrivacy, style: HrType.caption.copyWith(color: c.textSecondary)),
      ]),
    );
  }

  Widget _legend(Color color, String label) => Builder(
        builder: (context) => Row(mainAxisSize: MainAxisSize.min, children: [
          HrDot(color: color, size: 10),
          const SizedBox(width: 6),
          Text(label, style: HrType.caption.copyWith(color: context.hr.textSecondary)),
        ]),
      );
}

class LiveFeedCard extends ConsumerWidget {
  const LiveFeedCard({super.key, required this.board});
  final LiveBoard board;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final people = ref.watch(directoryByIdProvider);
    final sites = {for (final s in ref.watch(sitesProvider).value ?? const <Site>[]) s.id: s};
    return HrCard(
      title: l.attendanceFeed,
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        HrDot(color: c.present),
        const SizedBox(width: 6),
        Text(l.attendanceFeedLive, style: HrType.caption.copyWith(color: c.presentText)),
      ]),
      child: board.events.isEmpty
          ? HrEmpty(message: l.attendanceFeedEmpty)
          : Column(children: [
              for (final e in board.events.take(30))
                () {
                  final t = eventTone(l, e, board.dayStatus[e.employeeId]);
                  final site = sites[e.siteId];
                  final siteName = site == null ? null : pickName(lang, site.nameAr, site.nameEn);
                  final distance = l.commonMetersShort(Fmt.number((e.distanceM ?? 0).round(), lang));
                  final detail = switch (e) {
                    _ when e.isMock => l.attendanceFeedMock,
                    _ when e.result == EventResult.pendingException => '$siteName · $distance · ${l.attendanceFeedPendingManager}',
                    _ when e.uploadedLate => '$siteName · ${l.attendanceFeedOffline(Fmt.time(e.capturedOfflineAt, lang), Fmt.time(e.serverTime, lang))}',
                    _ when e.siteId == null => l.attendanceFeedHome,
                    _ => '$siteName · $distance · ${methodLabel(e.method)}',
                  };
                  return Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(border: Border(top: BorderSide(color: c.border))),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      SizedBox(width: 48, child: Text(Fmt.time(e.capturedOfflineAt ?? e.serverTime, lang), style: HrType.label.copyWith(color: c.textSecondary))),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(people[e.employeeId]?.name(lang) ?? '—', style: HrType.label.copyWith(color: c.textPrimary)),
                          Text(detail, style: HrType.caption.copyWith(color: c.textSecondary)),
                        ]),
                      ),
                      const SizedBox(width: HrSpace.s8),
                      HrStatusChip(label: t.label, tone: t.tone),
                    ]),
                  );
                }(),
            ]),
    );
  }
}
