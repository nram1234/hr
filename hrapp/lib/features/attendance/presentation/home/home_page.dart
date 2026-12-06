import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/today.dart';
import '../check_flow.dart';
import 'home_providers.dart';
import 'outside_zone.dart';
import 'working.dart';

/// Home tab (`Home.dc.html`). Never reads location: the big button opens Verify, which reads it once (D7).
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    return Scaffold(
      body: SafeArea(
        child: HrOfflineAware(
          child: switch (today) {
            AsyncData(:final value) => RefreshIndicator(
              onRefresh: () => ref.refresh(todayProvider.future),
              child: _HomeBody(today: value),
            ),
            AsyncError() => Padding(
              padding: const EdgeInsets.all(HrSpace.screen),
              child: HrError(onRetry: () => ref.invalidate(todayProvider)),
            ),
            _ => const Padding(padding: EdgeInsets.all(HrSpace.screen), child: HrSkeletonPage()),
          },
        ),
      ),
    );
  }
}

/// Rebuilds [builder] at every minute boundary with the server-corrected tenant wall clock.
class _MinuteClock extends ConsumerStatefulWidget {
  const _MinuteClock({required this.today, required this.builder});

  final TodayContext today;

  /// [now] = tenant wall clock, [instant] = server-corrected instant.
  final Widget Function(BuildContext context, DateTime now, DateTime instant) builder;

  @override
  ConsumerState<_MinuteClock> createState() => _MinuteClockState();
}

class _MinuteClockState extends ConsumerState<_MinuteClock> {
  Timer? _timer;

  DateTime get _instant => ref.read(clockProvider)().add(widget.today.serverOffset);

  void _schedule() {
    final now = _instant;
    final next = Duration(seconds: 60 - now.second, milliseconds: -now.millisecond);
    _timer = Timer(next, () {
      if (!mounted) return;
      setState(() {});
      _schedule();
    });
  }

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final instant = _instant;
    return widget.builder(context, tenantLocal(instant, widget.today.timeZone), instant);
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.today});

  final TodayContext today;

  @override
  Widget build(BuildContext context) => _MinuteClock(
    today: today,
    builder: (context, now, instant) => CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsetsDirectional.fromSTEB(HrSpace.screen, HrSpace.s16, HrSpace.screen, HrSpace.s12),
          sliver: SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Header(today: today, now: now),
                const SizedBox(height: HrSpace.s20),
                _ZoneCard(today: today),
                const SizedBox(height: HrSpace.s20),
                Expanded(
                  child: switch (today.phase) {
                    DayPhase.notCheckedIn => Consumer(
                      builder: (context, ref, _) => switch (ref.watch(lastCheckProvider)) {
                        LastCheck(assessment: Assessment(inside: false) && final a) when today.mode != DayMode.remote =>
                          OutsideZoneAction(today: today, now: now, assessment: a),
                        _ => _CheckInAction(today: today, now: now),
                      },
                    ),
                    // Working state (timer, check-out) — M-18.
                    DayPhase.checkedIn || DayPhase.checkedOut => WorkingAction(today: today, instant: instant),
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.today, required this.now});

  final TodayContext today;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final full = (lang == 'en' ? today.nameEn : null) ?? today.nameAr ?? '';
    final first = full.trim().split(RegExp(r'\s+')).first;
    final greeting = now.hour < 12 ? l.homeGreetingMorning(first) : l.homeGreetingEvening(first);
    final shift = today.shift;
    final shiftLine = switch (shift) {
      null => null,
      ShiftInfo(flexible: true) => l.homeFlexibleShift(Fmt.number((shift.requiredMinutes ?? 480) / 60, decimals: 1)),
      ShiftInfo(start: final s?, end: final e?) =>
        '${Fmt.westernDigits(lang == 'en' ? shift.nameEn ?? shift.nameAr : shift.nameAr)} · ${hhmm(s)}\u00A0\u2060–\u2060\u00A0${hhmm(e)}',
      _ => Fmt.westernDigits(lang == 'en' ? shift.nameEn ?? shift.nameAr : shift.nameAr),
    };
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(greeting, style: HrType.titleMedium.copyWith(color: c.textPrimary)),
              ),
              const SizedBox(height: 2),
              Text(
                [Fmt.dayDate(now, lang), ?shiftLine].join(' · '),
                style: HrType.caption.copyWith(color: c.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(width: HrSpace.s12),
        Semantics(
          button: true,
          label: l.homeNotifications,
          excludeSemantics: true,
          onTap: () => context.push(Routes.notifications),
          child: Material(
            color: c.bgSurface,
            shape: CircleBorder(side: BorderSide(color: c.border)),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => context.push(Routes.notifications),
              child: SizedBox.square(
                dimension: HrSize.touchTargetMin,
                child: Icon(Icons.notifications_none_rounded, size: 22, color: c.textSecondary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "18 دقيقة" under an hour; "4 ساعات و33 دقيقة" (or "ساعتين") from an hour on.
String duration(AppLocalizations l, int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  if (h == 0) return l.durationMinutes(m);
  if (m == 0) return l.durationHours(h);
  return l.durationJoin(l.durationHours(h), l.durationMinutes(m));
}

/// `HH:mm` for minutes after midnight.
String hhmm(int minutes) =>
    '${(minutes ~/ 60 % 24).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';

class _ZoneCard extends ConsumerWidget {
  const _ZoneCard({required this.today});

  final TodayContext today;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final last = ref.watch(lastCheckProvider);
    final remote = today.mode == DayMode.remote;
    final site = last?.assessment.site ?? (today.sites.isEmpty ? null : today.sites.first);

    var (String title, String subtitle, HrStatusChip? chip) = switch (today.mode) {
      DayMode.remote => (l.homeRemoteDay, l.homeRemoteHint, HrStatusChip(label: l.homeRemoteDay, tone: HrTone.remote)),
      _ when site == null =>
        today.mode == DayMode.field ? (l.homeFieldDay, l.homeFieldHint, null) : (l.homeNoSite, l.homeNoSiteHint, null),
      _ => (
        context.isArabic ? site.nameAr : site.nameEn ?? site.nameAr,
        last == null
            ? l.homeLocateOnPress
            : last.assessment.inside == false
            ? l.homeDistanceFromCentre(last.assessment.distanceM ?? 0)
            : l.homeDistanceAccuracy(last.assessment.distanceM ?? 0, last.fix.accuracyM.round()),
        switch (last?.assessment.inside) {
          true => HrStatusChip(label: l.homeInside, tone: HrTone.ok),
          false => HrStatusChip(label: l.homeOutside, tone: HrTone.absent),
          null => null,
        },
      ),
    };
    // After check-in the card reports the day, not a reading: present / awaiting the manager, check-in details.
    if (today.phase != DayPhase.notCheckedIn) {
      final inEv = today.lastInEvent;
      final receipt = ref.watch(lastReceiptProvider);
      final pending = today.phase == DayPhase.checkedIn && inEv?.result == 'pending_exception';
      chip = switch (today.phase) {
        DayPhase.checkedIn when pending => HrStatusChip(label: l.homePendingException, tone: HrTone.late),
        DayPhase.checkedIn => HrStatusChip(label: l.homePresent, tone: HrTone.ok),
        _ => chip,
      };
      if (!remote && site != null) {
        subtitle = today.phase == DayPhase.checkedOut
            ? l.homeOutAt(tenantHm(today.lastOut, today.timeZone))
            : receipt != null && receipt.kind == 'in' && receipt.distanceM != null && receipt.accuracyM != null
            ? l.homeDistanceAccuracy(receipt.distanceM!.round(), receipt.accuracyM!.round())
            : l.homeCheckedInAt(tenantHm(today.firstIn, today.timeZone));
      }
    }

    return Semantics(
      container: true,
      label: l.homeZoneSection,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: c.bgSurface,
          border: Border.all(color: c.border),
          borderRadius: BorderRadius.circular(HrRadius.webTile),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExcludeSemantics(
              child: SizedBox(
                height: 186,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final you = remote || site == null || last == null ? null : _youOffset(last, site);
                    final geo = ZoneMapGeometry.fit(box.biggest, you);
                    return Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _ZoneMapPainter(
                              colors: c,
                              geometry: geo,
                              showCircle: !remote && site != null,
                              youColor: last?.assessment.inside == false ? c.absent : c.present,
                            ),
                          ),
                        ),
                        // Tag beside the dot, on the side with room (map space is physical, not mirrored).
                        if (geo.you case final p?)
                          Positioned(
                            top: (p.dy - 13).clamp(4, box.maxHeight - 30),
                            left: p.dx <= box.maxWidth * .6 ? p.dx + 22 : null,
                            right: p.dx > box.maxWidth * .6 ? box.maxWidth - p.dx + 22 : null,
                            child: _MapTag(label: l.homeYou),
                          ),
                      ],
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(HrSpace.s16, 14, HrSpace.s16, 14),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(color: c.tint, shape: BoxShape.circle),
                    child: Icon(
                      remote ? Icons.home_work_outlined : Icons.location_on_outlined,
                      size: 20,
                      color: c.primary,
                    ),
                  ),
                  const SizedBox(width: HrSpace.s12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
                        Text(subtitle, style: HrType.caption.copyWith(color: c.textSecondary)),
                      ],
                    ),
                  ),
                  if (chip != null) ...[const SizedBox(width: HrSpace.s8), chip],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Where the last fix sits relative to the site centre, in site radii (east = +x, north = −y).
  static Offset _youOffset(LastCheck last, WorkSite site) {
    final dx = (last.fix.lng - site.lng) * 111320 * math.cos(site.lat * math.pi / 180);
    final dy = (last.fix.lat - site.lat) * 110540;
    return Offset(dx / site.radiusM, -dy / site.radiusM);
  }
}

class _MapTag extends StatelessWidget {
  const _MapTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return Container(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: c.bgSurface,
        border: Border.all(color: c.border),
        borderRadius: BorderRadius.circular(HrRadius.full),
      ),
      child: Text(
        label,
        style: HrType.caption.copyWith(fontWeight: FontWeight.w500, color: c.textPrimary),
      ),
    );
  }
}

/// Where the circle and the reading go on the schematic map. Scale: the circle is 74 px; when the reading is
/// further than fits, the circle shrinks (min 12 px) so the dot keeps its true direction and stays outside.
class ZoneMapGeometry {
  const ZoneMapGeometry({required this.centre, required this.radius, this.you});

  /// [you] = reading offset from the site centre in site radii (east +x, north −y).
  factory ZoneMapGeometry.fit(Size size, Offset? you) {
    final centre = size.center(Offset.zero);
    const full = 74.0;
    if (you == null) return ZoneMapGeometry(centre: centre, radius: full);
    const margin = 22.0;
    final d = you.distance;
    var scale = full;
    if (d > 0) {
      // Largest px-per-radius that keeps the dot inside the map along its direction.
      final ux = you.dx / d;
      final uy = you.dy / d;
      final tx = ux == 0 ? double.infinity : (size.width / 2 - margin) / ux.abs();
      final ty = uy == 0 ? double.infinity : (size.height / 2 - margin) / uy.abs();
      scale = math.max(12, math.min(full, math.min(tx, ty) / d));
    }
    return ZoneMapGeometry(centre: centre, radius: scale, you: centre + you * scale);
  }

  final Offset centre;
  final double radius;
  final Offset? you;
}

/// Schematic map (no tiles): street grid, the site circle and, after a press, where the reading was.
class _ZoneMapPainter extends CustomPainter {
  _ZoneMapPainter({required this.colors, required this.geometry, required this.showCircle, required this.youColor});

  final HrColors colors;
  final ZoneMapGeometry geometry;
  final bool showCircle;
  final Color youColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = colors.bgSunken);
    final street = Paint()..color = colors.bgApp.withValues(alpha: .9);
    for (var x = 0.0; x < size.width; x += 70) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 6, size.height), street);
    }
    for (var y = 0.0; y < size.height; y += 62) {
      canvas.drawRect(Rect.fromLTWH(0, y, size.width, 6), street);
    }
    final centre = geometry.centre;
    if (showCircle) {
      canvas
        ..drawCircle(centre, geometry.radius, Paint()..color = colors.primary.withValues(alpha: .16))
        ..drawCircle(
          centre,
          geometry.radius,
          Paint()
            ..color = colors.primary
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
      final marker = RRect.fromRectAndRadius(
        Rect.fromCenter(center: centre, width: 14, height: 14),
        const Radius.circular(4),
      );
      canvas
        ..drawRRect(marker, Paint()..color = colors.primary)
        ..drawRRect(
          marker,
          Paint()
            ..color = colors.bgSurface
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
    }
    if (geometry.you case final p?) {
      canvas
        ..drawCircle(p, 20, Paint()..color = youColor.withValues(alpha: .22))
        ..drawCircle(p, 8, Paint()..color = youColor)
        ..drawCircle(
          p,
          8,
          Paint()
            ..color = colors.bgSurface
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
    }
  }

  @override
  bool shouldRepaint(_ZoneMapPainter old) =>
      old.colors != colors ||
      old.geometry.radius != geometry.radius ||
      old.geometry.you != geometry.you ||
      old.showCircle != showCircle ||
      old.youColor != youColor;
}

/// State 1: big check-in button with the live server time and minutes to the shift start.
class _CheckInAction extends StatelessWidget {
  const _CheckInAction({required this.today, required this.now});

  final TodayContext today;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final start = today.shift?.flexible == false ? today.shift?.start : null;
    String? hint;
    if (start != null) {
      final diff = start - (now.hour * 60 + now.minute);
      if (diff > 0) {
        hint = l.homeTimeToStart(duration(l, diff));
      } else if (diff < 0 && -diff < today.shift!.lengthMinutes) {
        hint = l.homeStartedAgo(duration(l, -diff));
      }
    }
    void open() => context.push('${Routes.verify}?type=in');
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Semantics(
          button: true,
          label: l.homeCheckInNow,
          excludeSemantics: true,
          onTap: open,
          child: GestureDetector(
            onTap: open,
            child: Container(
              width: 184,
              height: 184,
              decoration: BoxDecoration(color: c.tint, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Container(
                width: 156,
                height: 156,
                decoration: BoxDecoration(
                  color: c.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(color: c.primary.withValues(alpha: .35), blurRadius: 28, offset: const Offset(0, 10)),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      hhmm(now.hour * 60 + now.minute),
                      textDirection: TextDirection.ltr,
                      style: HrType.displayTime.copyWith(color: c.onPrimary, height: 1.1),
                    ),
                    const SizedBox(height: 2),
                    Text(l.homeTapToCheckIn, style: HrType.label.copyWith(color: c.onPrimary)),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (hint != null) ...[
          const SizedBox(height: 14),
          Text(hint, style: HrType.bodySmall.copyWith(color: c.textSecondary)),
        ],
      ],
    );
  }
}
