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
import '../../auth/presentation/session_provider.dart';
import '../data/settings_repository.dart';

/// Sites & geofences: list + editor (map tap moves the centre, radius 50–300 m, coordinates, methods, out-of-zone policy).
class SitesEditor extends ConsumerWidget {
  const SitesEditor({super.key, this.siteId});
  final String? siteId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final sites = ref.watch(sitesProvider);
    final readOnly = ref.watch(sessionProvider)?.readOnly ?? true;
    void select(String? id) => context.go(Uri(path: Routes.settings, queryParameters: {'site': ?id}).toString());

    return HrAsync(
      value: sites,
      onRetry: () => ref.invalidate(sitesProvider),
      data: (list) {
        final creating = siteId == 'new';
        final selected = creating ? null : (list.where((s) => s.id == siteId).firstOrNull ?? list.firstOrNull);
        final listCard = HrCard(
          title: l.settingsSites(Fmt.number(list.length, lang)),
          trailing: readOnly ? null : TextButton(onPressed: () => select('new'), child: Text(l.settingsAddSite)),
          child: Column(children: [
            for (final s in list)
              Semantics(
                selected: s.id == selected?.id,
                button: true,
                child: InkWell(
                  borderRadius: BorderRadius.circular(HrRadius.webControl),
                  onTap: () => select(s.id),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: HrSpace.s4),
                    padding: const EdgeInsets.all(HrSpace.s8),
                    decoration: BoxDecoration(
                      color: s.id == selected?.id ? c.tint : Colors.transparent,
                      borderRadius: BorderRadius.circular(HrRadius.webControl),
                    ),
                    child: Row(children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(color: s.id == selected?.id ? c.primary : c.bgSunken, borderRadius: BorderRadius.circular(HrRadius.sm)),
                        child: Icon(s.kind == SiteKind.branch ? Icons.apartment : Icons.storefront_outlined, size: 18, color: s.id == selected?.id ? c.onPrimary : c.textSecondary),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(pickName(lang, s.nameAr, s.nameEn), style: HrType.label.copyWith(color: c.textPrimary)),
                          Text(
                            l.settingsSiteMeta(switch (s.kind) { SiteKind.branch => l.settingsSiteBranch, SiteKind.client => l.settingsSiteClient, SiteKind.other => l.settingsSiteOther }, Fmt.number(s.radiusM, lang)),
                            style: HrType.caption.copyWith(color: c.textSecondary),
                          ),
                        ]),
                      ),
                      if (!s.active) Icon(Icons.pause_circle_outline, size: 16, color: c.textTertiary),
                    ]),
                  ),
                ),
              ),
          ]),
        );
        final editor = (selected == null && !creating)
            ? const HrCard(child: HrEmpty())
            : SiteForm(key: ValueKey(selected?.id ?? 'new'), site: selected, readOnly: readOnly, onSaved: select);
        return LayoutBuilder(builder: (context, box) {
          if (box.maxWidth < 900) return Column(children: [listCard, const SizedBox(height: HrSpace.s20), editor]);
          return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(width: 320, child: listCard),
            const SizedBox(width: HrSpace.s20),
            Expanded(child: editor),
          ]);
        });
      },
    );
  }
}

class SiteForm extends ConsumerStatefulWidget {
  const SiteForm({super.key, required this.site, required this.readOnly, required this.onSaved});
  final Site? site;
  final bool readOnly;
  final ValueChanged<String> onSaved;

  @override
  ConsumerState<SiteForm> createState() => _SiteFormState();
}

class _SiteFormState extends ConsumerState<SiteForm> {
  late Site _s;
  late final _nameAr = TextEditingController(text: widget.site?.nameAr ?? '');
  late final _nameEn = TextEditingController(text: widget.site?.nameEn ?? '');
  late final _client = TextEditingController(text: widget.site?.clientName ?? '');
  late final _lat = TextEditingController();
  late final _lng = TextEditingController();
  bool _busy = false;
  bool _dirty = false;

  @override
  void initState() {
    super.initState();
    final tenant = ref.read(sessionProvider)?.tenantId ?? '';
    final settings = ref.read(tenantProvider).value?.settings;
    final defaultRadius = ((settings?['geofence'] as Map?)?['radius_m'] as num?)?.toInt() ?? 100;
    _s = widget.site ?? Site(id: '', tenantId: tenant, nameAr: '', kind: SiteKind.client, lat: 30.0444, lng: 31.2357, radiusM: defaultRadius);
    _syncCoords();
  }

  void _syncCoords() {
    _lat.text = _s.lat.toStringAsFixed(6);
    _lng.text = _s.lng.toStringAsFixed(6);
  }

  void _update(Site s, {bool coords = false}) => setState(() {
        _s = s;
        _dirty = true;
        if (coords) _syncCoords();
      });

  @override
  void dispose() {
    for (final c in [_nameAr, _nameEn, _client, _lat, _lng]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l = context.l10n;
    final lat = double.tryParse(_lat.text.trim());
    final lng = double.tryParse(_lng.text.trim());
    if (_nameAr.text.trim().isEmpty || lat == null || lng == null || lat.abs() > 90 || lng.abs() > 180) {
      showHrSnack(context, l.commonRequired, error: true);
      return;
    }
    if (_s.kind == SiteKind.branch && _s.branchId == null) {
      showHrSnack(context, '${l.employeesColBranch}: ${l.commonRequired}', error: true);
      return;
    }
    setState(() => _busy = true);
    try {
      final id = await ref.read(settingsRepositoryProvider).saveSite(
            _s.copyWith(
              nameAr: _nameAr.text.trim(),
              nameEn: _nameEn.text.trim().isEmpty ? null : _nameEn.text.trim(),
              clientName: _client.text.trim().isEmpty ? null : _client.text.trim(),
              lat: lat,
              lng: lng,
            ),
            isNew: widget.site == null,
          );
      if (mounted) {
        setState(() => _dirty = false);
        showHrSnack(context, l.settingsSaved);
        widget.onSaved(id);
      }
    } catch (_) {
      if (mounted) showHrSnack(context, l.commonErrorBody, error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.hr;
    final lang = context.lang;
    final ro = widget.readOnly;
    final branches = ref.watch(branchesProvider).value ?? const <Branch>[];
    final accuracy = ((ref.watch(tenantProvider).value?.settings['geofence'] as Map?)?['accuracy_limit_m'] as num?)?.toInt() ?? 50;
    final center = LatLng(_s.lat, _s.lng);
    final name = _nameAr.text.isEmpty ? '—' : _nameAr.text;

    return HrCard(
      title: widget.site == null ? l.settingsAddSite : pickName(lang, _s.nameAr, _s.nameEn),
      trailing: ro
          ? null
          : Row(mainAxisSize: MainAxisSize.min, children: [
              if (_dirty) TextButton(onPressed: () => widget.onSaved(widget.site?.id ?? ''), child: Text(l.commonCancel)),
              HrPrimaryButton(label: l.commonSave, busy: _busy, onPressed: _dirty || widget.site == null ? _save : null),
            ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(
          height: 320,
          child: HrMap(
            key: ValueKey('${_s.lat}-${_s.lng}'),
            center: center,
            zoom: 17,
            circles: [HrMapCircle(center: center, radiusM: _s.radiusM.toDouble())],
            points: [HrMapPoint(at: center, color: c.primary, size: 10)],
            onTap: ro ? null : (p) => _update(_s.copyWith(lat: p.latitude, lng: p.longitude), coords: true),
            semanticLabel: l.settingsSiteMapA11y(name, Fmt.number(_s.radiusM, lang)),
          ),
        ),
        if (!ro) Padding(padding: const EdgeInsets.only(top: HrSpace.s8), child: Text(l.settingsDragHint, style: HrType.caption.copyWith(color: c.textSecondary))),
        const SizedBox(height: HrSpace.s16),
        Text(l.settingsRadius(Fmt.number(_s.radiusM, lang)), style: HrType.label.copyWith(color: c.textPrimary)),
        Slider(
          value: _s.radiusM.toDouble(),
          min: 50,
          max: 300,
          divisions: 25,
          label: l.commonMetersShort(Fmt.number(_s.radiusM, lang)),
          semanticFormatterCallback: (v) => l.commonMetersShort(Fmt.number(v.round(), lang)),
          onChanged: ro ? null : (v) => _update(_s.copyWith(radiusM: v.round())),
        ),
        Row(children: [
          Text(l.commonMetersShort(Fmt.number(50, lang)), style: HrType.caption.copyWith(color: c.textSecondary)),
          const Spacer(),
          Text(l.commonMetersShort(Fmt.number(300, lang)), style: HrType.caption.copyWith(color: c.textSecondary)),
        ]),
        const SizedBox(height: HrSpace.s16),
        Wrap(spacing: HrSpace.s12, runSpacing: HrSpace.s12, children: [
          SizedBox(width: 260, child: TextField(controller: _nameAr, enabled: !ro, decoration: InputDecoration(labelText: l.settingsSiteName), onChanged: (_) => setState(() => _dirty = true))),
          SizedBox(width: 260, child: TextField(controller: _nameEn, enabled: !ro, decoration: InputDecoration(labelText: '${l.settingsSiteName} (EN)'), onChanged: (_) => setState(() => _dirty = true))),
          SizedBox(
            width: 200,
            child: DropdownButtonFormField<SiteKind>(
              initialValue: _s.kind,
              decoration: InputDecoration(labelText: l.settingsSiteKind),
              items: [
                DropdownMenuItem(value: SiteKind.branch, child: Text(l.settingsSiteBranch)),
                DropdownMenuItem(value: SiteKind.client, child: Text(l.settingsSiteClient)),
                DropdownMenuItem(value: SiteKind.other, child: Text(l.settingsSiteOther)),
              ],
              onChanged: ro ? null : (k) => _update(_s.copyWith(kind: k ?? _s.kind)),
            ),
          ),
          if (_s.kind == SiteKind.branch)
            SizedBox(
              width: 260,
              child: DropdownButtonFormField<String>(
                initialValue: _s.branchId,
                decoration: InputDecoration(labelText: l.employeesColBranch),
                items: [for (final b in branches) DropdownMenuItem(value: b.id, child: Text(pickName(lang, b.nameAr, b.nameEn)))],
                onChanged: ro ? null : (v) => _update(_s.copyWith(branchId: v)),
              ),
            )
          else
            SizedBox(width: 260, child: TextField(controller: _client, enabled: !ro, decoration: InputDecoration(labelText: l.settingsSiteClientName), onChanged: (_) => setState(() => _dirty = true))),
        ]),
        const SizedBox(height: HrSpace.s16),
        Text(l.settingsCoordinates, style: HrType.label.copyWith(color: c.textPrimary)),
        const SizedBox(height: HrSpace.s8),
        Wrap(spacing: HrSpace.s12, children: [
          SizedBox(width: 200, child: TextField(controller: _lat, enabled: !ro, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: l.settingsLatitude), onChanged: (_) => setState(() => _dirty = true))),
          SizedBox(width: 200, child: TextField(controller: _lng, enabled: !ro, textDirection: TextDirection.ltr, decoration: InputDecoration(labelText: l.settingsLongitude), onChanged: (_) => setState(() => _dirty = true))),
        ]),
        const SizedBox(height: HrSpace.s16),
        Text(l.settingsMethods, style: HrType.label.copyWith(color: c.textPrimary)),
        for (final (m, label) in [(CheckMethod.gps, l.settingsMethodGps), (CheckMethod.qr, l.settingsMethodQr), (CheckMethod.wifi, l.settingsMethodWifi)])
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(label, style: HrType.bodySmall),
            value: _s.allowedMethods.contains(m),
            onChanged: ro || (m == CheckMethod.gps && _s.allowedMethods.length == 1 && _s.allowedMethods.contains(m))
                ? null
                : (on) => _update(_s.copyWith(allowedMethods: on ? [..._s.allowedMethods, m] : _s.allowedMethods.where((x) => x != m).toList())),
          ),
        const SizedBox(height: HrSpace.s8),
        Text(l.settingsOutOfZone, style: HrType.label.copyWith(color: c.textPrimary)),
        RadioGroup<OutOfZonePolicy>(
          groupValue: _s.outOfZonePolicy ?? OutOfZonePolicy.exception,
          onChanged: (v) {
            if (!ro && v != null) _update(_s.copyWith(outOfZonePolicy: v));
          },
          child: Column(children: [
            RadioListTile<OutOfZonePolicy>(contentPadding: EdgeInsets.zero, value: OutOfZonePolicy.reject, title: Text(l.settingsOutOfZoneReject, style: HrType.bodySmall)),
            RadioListTile<OutOfZonePolicy>(contentPadding: EdgeInsets.zero, value: OutOfZonePolicy.exception, title: Text(l.settingsOutOfZoneException, style: HrType.bodySmall)),
          ]),
        ),
        Text(l.settingsAccuracyNote(Fmt.number(_s.accuracyLimitM ?? accuracy, lang)), style: HrType.caption.copyWith(color: c.textSecondary)),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.settingsSiteActive, style: HrType.bodySmall),
          value: _s.active,
          onChanged: ro ? null : (v) => _update(_s.copyWith(active: v)),
        ),
      ]),
    );
  }
}
