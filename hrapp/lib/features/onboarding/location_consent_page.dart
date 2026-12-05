import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/location/location_permission.dart';
import '../../core/theme/theme.dart';
import '../../core/widgets/widgets.dart';
import 'consent_provider.dart';

/// Pre-permission explainer (`LocationConsent.dc.html`). The OS permission prompt is shown only
/// after "موافق، اسمح بالموقع"; "مش دلوقتي" continues without it.
class LocationConsentPage extends ConsumerStatefulWidget {
  const LocationConsentPage({super.key});

  @override
  ConsumerState<LocationConsentPage> createState() => _LocationConsentPageState();
}

class _LocationConsentPageState extends ConsumerState<LocationConsentPage> {
  bool _busy = false;

  Future<void> _accept() async {
    setState(() => _busy = true);
    final access = await ref.read(consentProvider.notifier).accept();
    if (!mounted) return;
    setState(() => _busy = false);
    if (access == LocationAccess.deniedForever) {
      // The router has already moved on; tell the user once how to fix it.
      final l = context.l10n;
      final permission = ref.read(locationPermissionProvider);
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          content: Text(l.consentDeniedForever),
          action: SnackBarAction(label: l.consentOpenSettings, onPressed: permission.openSettings),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    final l = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
              sliver: SliverFillRemaining(
                hasScrollBody: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _ZoneIllustration(badge: l.consentMapBadge),
                    const SizedBox(height: 22),
                    Semantics(
                      header: true,
                      child: Text(l.consentHeading, style: HrType.titleLarge.copyWith(fontSize: 24, height: 1.5)),
                    ),
                    const SizedBox(height: HrSpace.s8),
                    Text(l.consentLead, style: HrType.body.copyWith(color: c.textSecondary, height: 1.75)),
                    const SizedBox(height: HrSpace.s20),
                    _Point(icon: Icons.touch_app_outlined, title: l.consentWhenTitle, body: l.consentWhenBody),
                    const SizedBox(height: HrSpace.s12),
                    _Point(icon: Icons.my_location_outlined, title: l.consentWhatTitle, body: l.consentWhatBody),
                    const SizedBox(height: HrSpace.s12),
                    _Point(icon: Icons.visibility_outlined, title: l.consentWhoTitle, body: l.consentWhoBody),
                    const Spacer(),
                    const SizedBox(height: HrSpace.s20),
                    HrButton(label: l.consentAccept, loading: _busy, onPressed: _accept),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: _busy ? null : () => ref.read(consentProvider.notifier).defer(),
                      style: TextButton.styleFrom(
                        foregroundColor: c.textSecondary,
                        minimumSize: const Size.fromHeight(48),
                        textStyle: HrType.bodyStrong,
                      ),
                      child: Text(l.consentLater),
                    ),
                    TextButton(
                      onPressed: () => _showPolicy(context),
                      style: TextButton.styleFrom(
                        foregroundColor: c.primary,
                        minimumSize: const Size.fromHeight(HrSize.touchTargetMin),
                        textStyle: HrType.caption,
                      ),
                      child: Text(l.consentPolicy),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showPolicy(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.consentPolicyTitle, style: HrType.titleMedium),
            const SizedBox(height: HrSpace.s12),
            Text(
              context.l10n.consentPolicyBody,
              style: HrType.body.copyWith(color: context.hr.textSecondary, height: 1.8),
            ),
          ],
        ),
      ),
    ),
  );
}

class _Point extends StatelessWidget {
  const _Point({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: c.tint, borderRadius: BorderRadius.circular(HrRadius.webControl)),
            child: Icon(icon, size: 20, color: c.primary),
          ),
          const SizedBox(width: HrSpace.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: HrType.bodyStrong.copyWith(color: c.textPrimary)),
                Text(body, style: HrType.bodySmall.copyWith(color: c.textSecondary, height: 1.6)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Decorative map card: grid, dashed geofence circle, navy pin, badge (hidden from screen readers).
class _ZoneIllustration extends StatelessWidget {
  const _ZoneIllustration({required this.badge});

  final String badge;

  @override
  Widget build(BuildContext context) {
    final c = context.hr;
    return ExcludeSemantics(
      child: Container(
        height: 150,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: BorderRadius.circular(HrRadius.webTile),
          border: Border.all(color: c.border),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _ZonePainter(grid: c.bgSunken, fill: c.tint, ring: c.primary),
              ),
            ),
            Center(child: Icon(Icons.location_on, size: 44, color: c.primary)),
            PositionedDirectional(
              end: 16,
              bottom: 14,
              child: Container(
                padding: const EdgeInsetsDirectional.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: c.bgSurface,
                  borderRadius: BorderRadius.circular(HrRadius.full),
                  border: Border.all(color: c.border),
                ),
                child: Text(
                  badge,
                  style: HrType.caption.copyWith(color: c.primary, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ZonePainter extends CustomPainter {
  _ZonePainter({required this.grid, required this.fill, required this.ring});

  final Color grid, fill, ring;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 34) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
    for (double y = 0; y < size.height; y += 34) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
    final center = size.center(Offset.zero);
    canvas.drawCircle(center, 60, Paint()..color = fill);
    final dash = Paint()
      ..color = ring
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    const segments = 36;
    for (var i = 0; i < segments; i += 2) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: 60),
        i * 2 * 3.14159 / segments,
        2 * 3.14159 / segments,
        false,
        dash,
      );
    }
  }

  @override
  bool shouldRepaint(_ZonePainter old) => old.grid != grid || old.fill != fill || old.ring != ring;
}
