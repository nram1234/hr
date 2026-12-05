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
import 'home_providers.dart';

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
  final Widget Function(BuildContext context, DateTime now) builder;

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
  Widget build(BuildContext context) => widget.builder(context, tenantLocal(_instant, widget.today.timeZone));
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.today});

  final TodayContext today;

  @override
  Widget build(BuildContext context) => _MinuteClock(
    today: today,
    builder: (context, now) => CustomScrollView(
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
                    DayPhase.notCheckedIn => _CheckInAction(today: today, now: now),
                    // Working state (timer, check-out) — M-18.
                    DayPhase.checkedIn => _Note(text: context.l10n.homeCheckedInAt(Fmt.time(today.lastIn))),
                    DayPhase.checkedOut => _Note(text: context.l10n.homeDayDone),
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
        '${Fmt.westernDigits(lang == 'en' ? shift.nameEn ?? shift.nameAr : shift.nameAr)} · ${_hhmm(s)}\u00A0–\u00A0${_hhmm(e)}',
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

String _hhmm(int minutes) =>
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

    final (String title, String subtitle, HrStatusChip? chip) = switch (today.mode) {
      DayMode.remote => (l.homeRemoteDay, l.homeRemoteHint, HrStatusChip(label: l.homeRemoteDay, tone: HrTone.remote)),
      _ when site == null =>
        today.mode == DayMode.field ? (l.homeFieldDay, l.homeFieldHint, null) : (l.homeNoSite, l.homeNoSiteHint, null),
      _ => (
        context.isArabic ? site.nameAr : site.nameEn ?? site.nameAr,
        last == null
            ? l.homeLocateOnPress
            : l.homeDistanceAccuracy(last.assessment.distanceM ?? 0, last.fix.accuracyM.round()),
        switch (last?.assessment.inside) {
          true => HrStatusChip(label: l.homeInside, tone: HrTone.ok),
          false => HrStatusChip(label: l.homeOutside, tone: HrTone.absent),
          null => null,
        },
      ),
    };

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
                child: CustomPaint(
                  painter: _ZoneMapPainter(
                    colors: c,
                    showCircle: !remote && site != null,
                    you: remote || site == null || last == null ? null : _youOffset(last, site),
                    youColor: last?.assessment.inside == false ? c.absent : c.present,
                  ),
                  child: last == null || remote || site == null
                      ? null
                      : Align(
                          alignment: const Alignment(0.42, -0.62),
                          child: _MapTag(label: l.homeYou),
                        ),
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

/// Schematic map (no tiles): street grid, the site circle and, after a press, where the reading was.
class _ZoneMapPainter extends CustomPainter {
  _ZoneMapPainter({required this.colors, required this.showCircle, required this.you, required this.youColor});

  final HrColors colors;
  final bool showCircle;
  final Offset? you;
  final Color youColor;

  static const _radius = 74.0;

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
    final centre = size.center(Offset.zero);
    if (showCircle) {
      canvas
        ..drawCircle(centre, _radius, Paint()..color = colors.primary.withValues(alpha: .16))
        ..drawCircle(
          centre,
          _radius,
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
    if (you case final o?) {
      final maxX = size.width / 2 - 24;
      final maxY = size.height / 2 - 24;
      final p = centre + Offset((o.dx * _radius).clamp(-maxX, maxX), (o.dy * _radius).clamp(-maxY, maxY));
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
      old.colors != colors || old.showCircle != showCircle || old.you != you || old.youColor != youColor;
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
        hint = l.homeMinutesToStart(diff);
      } else if (diff < 0 && -diff < today.shift!.lengthMinutes) {
        hint = l.homeShiftStartedAgo(-diff);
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
                      _hhmm(now.hour * 60 + now.minute),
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

class _Note extends StatelessWidget {
  const _Note({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Center(
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: HrType.body.copyWith(color: context.hr.textSecondary),
    ),
  );
}
