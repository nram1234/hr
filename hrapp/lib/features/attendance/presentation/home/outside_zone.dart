import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/routes.dart';
import '../../../../core/l10n/l10n.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/check_error.dart';
import '../../domain/today.dart';
import '../check_flow.dart';
import 'home_page.dart' show hhmm;

/// State 2 (`Home.dc.html`, outside): the last press's reading was outside every circle.
/// Check-in is disabled; with policy `exception` the employee can send a request with a reason.
class OutsideZoneAction extends StatelessWidget {
  const OutsideZoneAction({super.key, required this.today, required this.now, required this.assessment});

  final TodayContext today;
  final DateTime now;
  final Assessment assessment;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final meters = assessment.distanceM ?? 0;
    final radius = (assessment.site?.radiusM ?? 100).round();
    final canRequest = assessment.policy == OutOfZonePolicy.exception;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Semantics(
            label: '${hhmm(now.hour * 60 + now.minute)} · ${l.homeUnavailable}',
            enabled: false,
            excludeSemantics: true,
            child: Container(
              width: 164,
              height: 164,
              decoration: BoxDecoration(
                color: c.bgSunken,
                shape: BoxShape.circle,
                border: Border.all(width: 8, color: Color.lerp(c.bgSunken, c.bgApp, .5)!),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    hhmm(now.hour * 60 + now.minute),
                    textDirection: TextDirection.ltr,
                    style: HrType.displayTime.copyWith(fontSize: 40, height: 1.1, color: c.textTertiary),
                  ),
                  Text(l.homeUnavailable, style: HrType.bodySmall.copyWith(color: c.textTertiary)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: HrSpace.s12),
        Semantics(
          liveRegion: true,
          child: Container(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
            decoration: BoxDecoration(color: c.absentBg, borderRadius: BorderRadius.circular(HrRadius.webControl)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.error_outline_rounded, size: 20, color: c.absentText),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    canRequest ? l.homeOutsideAlert(meters, radius) : l.homeOutsideAlertReject(meters, radius),
                    style: HrType.bodySmall.copyWith(color: c.absentText, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: HrSpace.s12),
        if (canRequest)
          HrButton(
            label: l.homeRequestException,
            kind: HrButtonKind.secondary,
            onPressed: () => showExceptionSheet(context, today),
          ),
        TextButton.icon(
          onPressed: () => context.push('${Routes.verify}?type=in'),
          icon: const Icon(Icons.my_location_rounded, size: 18),
          label: Text(l.homeRecheck),
          style: TextButton.styleFrom(
            foregroundColor: c.primary,
            minimumSize: const Size.fromHeight(HrSize.touchTargetMin),
            textStyle: HrType.label,
          ),
        ),
      ],
    );
  }
}

/// Bottom sheet: reason (quick picks + free text) → fresh location read → `attendance_check` with
/// `exception_reason` → `pending_exception` for the direct manager.
Future<void> showExceptionSheet(BuildContext context, TodayContext today) async {
  final sent = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => ExceptionSheet(today: today),
  );
  if ((sent ?? false) && context.mounted) {
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(SnackBar(content: Text(context.l10n.exceptionSent)));
  }
}

class ExceptionSheet extends ConsumerStatefulWidget {
  const ExceptionSheet({super.key, required this.today});

  final TodayContext today;

  @override
  ConsumerState<ExceptionSheet> createState() => _ExceptionSheetState();
}

class _ExceptionSheetState extends ConsumerState<ExceptionSheet> {
  final _form = GlobalKey<FormState>();
  final _reason = TextEditingController();
  bool _busy = false;
  CheckError? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!(_form.currentState?.validate() ?? false)) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final outcome = await ref
        .read(checkFlowProvider)
        .locateAndSend(widget.today, kind: 'in', exceptionReason: _reason.text.trim());
    if (!mounted) return;
    switch (outcome) {
      case CheckDone():
        Navigator.of(context).pop(true);
      case CheckFailed(:final error):
        setState(() {
          _busy = false;
          _error = error;
        });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final quick = [l.exceptionQuickClient, l.exceptionQuickOtherSite, l.exceptionQuickGps];
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(
        HrSpace.s24,
        0,
        HrSpace.s24,
        HrSpace.s24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(header: true, child: Text(l.exceptionTitle, style: HrType.titleMedium)),
              const SizedBox(height: HrSpace.s8),
              Text(l.exceptionBody, style: HrType.bodySmall.copyWith(color: c.textSecondary, height: 1.6)),
              const SizedBox(height: HrSpace.s16),
              Wrap(
                spacing: HrSpace.s8,
                runSpacing: HrSpace.s8,
                children: [
                  for (final q in quick)
                    ActionChip(
                      label: Text(q),
                      onPressed: _busy
                          ? null
                          : () => setState(() {
                              _reason.text = q;
                              _reason.selection = TextSelection.collapsed(offset: q.length);
                            }),
                    ),
                ],
              ),
              const SizedBox(height: HrSpace.s12),
              HrField(
                label: l.exceptionReasonLabel,
                controller: _reason,
                enabled: !_busy,
                textInputAction: TextInputAction.send,
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (_) => _send(),
                validator: (v) => (v?.trim().length ?? 0) < 5 ? l.exceptionReasonRequired : null,
              ),
              if (_error case final e?) ...[
                const SizedBox(height: HrSpace.s12),
                Semantics(
                  liveRegion: true,
                  child: Text(checkErrorMessage(l, e), style: HrType.bodySmall.copyWith(color: c.absentText)),
                ),
              ],
              const SizedBox(height: HrSpace.s20),
              HrButton(label: l.exceptionSend, loading: _busy, onPressed: _send),
            ],
          ),
        ),
      ),
    );
  }
}
