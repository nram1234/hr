import 'dart:math' as math;

import 'package:timezone/data/latest_10y.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import '../../../core/models/enums.dart';

export '../../../core/models/enums.dart' show OutOfZonePolicy;

/// Pure helpers for the Home check-in card. Display only — `attendance_check` decides on the server.

enum DayMode { office, remote, field }

const _dowKeys = ['mon', 'tue', 'wed', 'thu', 'fri', 'sat', 'sun']; // DateTime.weekday 1..7

/// Mirrors `public.employee_day_mode` (migration 0016). [date] is the tenant-local work date.
DayMode dayMode(String? workType, Map<String, dynamic>? hybrid, DateTime date) {
  switch (workType) {
    case 'remote':
      return DayMode.remote;
    case 'field':
      return DayMode.field;
    case 'hybrid':
      final v = hybrid?[_dowKeys[date.weekday - 1]];
      return v == 'remote' ? DayMode.remote : (v == 'field' ? DayMode.field : DayMode.office);
  }
  return DayMode.office;
}

/// Great-circle distance in metres.
double distanceM(double lat1, double lng1, double lat2, double lng2) {
  const r = 6371000.0;
  double rad(double d) => d * math.pi / 180;
  final dLat = rad(lat2 - lat1);
  final dLng = rad(lng2 - lng1);
  final h =
      math.pow(math.sin(dLat / 2), 2) + math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLng / 2), 2);
  return 2 * r * math.asin(math.sqrt(h));
}

/// `out_of_zone_policy` text → enum; anything but `reject` is `exception` (the default).
OutOfZonePolicy parsePolicy(Object? v) => v == 'reject' ? OutOfZonePolicy.reject : OutOfZonePolicy.exception;

/// A geofence circle from `site_list`.
class WorkSite {
  const WorkSite({
    required this.id,
    required this.nameAr,
    this.nameEn,
    required this.lat,
    required this.lng,
    required this.radiusM,
    this.accuracyLimitM,
    this.policy,
  });

  factory WorkSite.fromRow(Map<String, dynamic> r) => WorkSite(
    id: r['id'] as String,
    nameAr: r['name_ar'] as String,
    nameEn: r['name_en'] as String?,
    lat: (r['lat'] as num).toDouble(),
    lng: (r['lng'] as num).toDouble(),
    radiusM: (r['radius_m'] as num).toDouble(),
    accuracyLimitM: (r['accuracy_limit_m'] as num?)?.toDouble(),
    policy: r['out_of_zone_policy'] == null ? null : parsePolicy(r['out_of_zone_policy']),
  );

  final String id;
  final String nameAr;
  final String? nameEn;
  final double lat;
  final double lng;
  final double radiusM;
  final double? accuracyLimitM;
  final OutOfZonePolicy? policy;
}

/// Tenant geofence defaults (`tenants.settings.geofence`).
class GeofenceDefaults {
  const GeofenceDefaults({
    this.accuracyLimitM = 50,
    this.policy = OutOfZonePolicy.exception,
    this.offlineWindowHours = 12,
  });

  factory GeofenceDefaults.fromSettings(Map<String, dynamic>? s) {
    final g = s?['geofence'] as Map<String, dynamic>?;
    return GeofenceDefaults(
      accuracyLimitM: (g?['accuracy_limit_m'] as num?)?.toDouble() ?? 50,
      policy: parsePolicy(g?['out_of_zone_policy']),
      offlineWindowHours: (s?['offline_window_hours'] as num?)?.toInt() ?? 12,
    );
  }

  final double accuracyLimitM;
  final OutOfZonePolicy policy;
  final int offlineWindowHours;
}

/// Nearest site, inside/outside its circle, accuracy against site → tenant limit, out-of-zone policy.
class Assessment {
  const Assessment({
    required this.site,
    required this.distanceM,
    required this.inside,
    required this.accuracyOk,
    required this.accuracyLimitM,
    required this.policy,
  });

  final WorkSite? site;
  final int? distanceM;

  /// `null` on remote days (no geofence).
  final bool? inside;
  final bool accuracyOk;
  final double accuracyLimitM;
  final OutOfZonePolicy policy;
}

Assessment assess({
  required double lat,
  required double lng,
  required double accuracyM,
  required List<WorkSite> sites,
  required DayMode mode,
  required GeofenceDefaults defaults,
}) {
  WorkSite? best;
  var bestD = 0.0;
  if (mode != DayMode.remote) {
    for (final s in sites) {
      final d = distanceM(lat, lng, s.lat, s.lng);
      if (best == null || d - s.radiusM < bestD - best.radiusM) {
        best = s;
        bestD = d;
      }
    }
  }
  final limit = best?.accuracyLimitM ?? defaults.accuracyLimitM;
  return Assessment(
    site: best,
    distanceM: best == null ? null : bestD.round(),
    inside: mode == DayMode.remote ? null : (best != null && bestD <= best.radiusM),
    accuracyOk: accuracyM <= limit,
    accuracyLimitM: limit,
    policy: best?.policy ?? defaults.policy,
  );
}

/// Assigned shift (`employees.shift`).
class ShiftInfo {
  const ShiftInfo({
    required this.nameAr,
    this.nameEn,
    this.start,
    this.end,
    this.requiredMinutes,
    this.flexible = false,
  });

  factory ShiftInfo.fromRow(Map<String, dynamic> r) => ShiftInfo(
    nameAr: r['name_ar'] as String,
    nameEn: r['name_en'] as String?,
    start: timeToMinutes(r['start_time'] as String?),
    end: timeToMinutes(r['end_time'] as String?),
    requiredMinutes: (r['required_minutes'] as num?)?.toInt(),
    flexible: r['flexible'] as bool? ?? false,
  );

  final String nameAr;
  final String? nameEn;

  /// Minutes after local midnight.
  final int? start;
  final int? end;
  final int? requiredMinutes;
  final bool flexible;

  /// Shift length (handles crossing midnight).
  int get lengthMinutes {
    if (start == null || end == null) return requiredMinutes ?? 480;
    return end! > start! ? end! - start! : end! + 1440 - start!;
  }
}

/// `"HH:MM[:SS]"` → minutes after midnight.
int? timeToMinutes(String? t) {
  if (t == null || t.isEmpty) return null;
  final p = t.split(':');
  return (int.tryParse(p[0]) ?? 0) * 60 + (p.length > 1 ? int.tryParse(p[1]) ?? 0 : 0);
}

class TodayEvent {
  const TodayEvent({required this.kind, required this.result, required this.serverTime});

  factory TodayEvent.fromRow(Map<String, dynamic> r) => TodayEvent(
    kind: r['kind'] as String,
    result: r['result'] as String,
    serverTime: DateTime.parse(r['server_time'] as String),
  );

  final String kind;
  final String result;
  final DateTime serverTime;
}

enum DayPhase { notCheckedIn, checkedIn, checkedOut }

/// Where the person is in the day. Pending exceptions count (the manager decides later).
({DayPhase phase, DateTime? lastIn}) dayPhase(List<TodayEvent> events) {
  final valid = events.where((e) => e.result == 'accepted' || e.result == 'pending_exception').toList()
    ..sort((a, b) => a.serverTime.compareTo(b.serverTime));
  if (valid.isEmpty) return (phase: DayPhase.notCheckedIn, lastIn: null);
  final ins = valid.where((e) => e.kind == 'in');
  return (
    phase: valid.last.kind == 'in' ? DayPhase.checkedIn : DayPhase.checkedOut,
    lastIn: ins.isEmpty ? null : ins.last.serverTime,
  );
}

var _tzReady = false;

tz.Location _location(String? timeZone) {
  if (!_tzReady) {
    tzdata.initializeTimeZones();
    _tzReady = true;
  }
  try {
    return tz.getLocation(timeZone ?? 'Africa/Cairo');
  } on tz.LocationNotFoundException {
    return tz.getLocation('Africa/Cairo');
  }
}

/// Tenant wall-clock time for an instant (fields read as local; don't call `.toLocal()` on it).
DateTime tenantLocal(DateTime instant, String? timeZone) {
  final l = tz.TZDateTime.from(instant, _location(timeZone));
  return DateTime(l.year, l.month, l.day, l.hour, l.minute, l.second);
}

/// The instant of a tenant wall-clock time (handles DST); [day] may overflow into the next month.
DateTime tenantInstant(int year, int month, int day, int hour, int minute, String? timeZone) =>
    tz.TZDateTime(_location(timeZone), year, month, day, hour, minute).toUtc();

/// Tenant-local calendar date (no time) for an instant; unknown zone → Africa/Cairo.
DateTime tenantDate(DateTime instant, String? timeZone) {
  final l = tenantLocal(instant, timeZone);
  return DateTime.utc(l.year, l.month, l.day);
}

/// Everything the Home check-in card needs for today.
class TodayContext {
  const TodayContext({
    required this.workDate,
    required this.mode,
    required this.sites,
    required this.events,
    required this.defaults,
    this.shift,
    this.timeZone,
    this.nameAr,
    this.nameEn,
    this.serverOffset = Duration.zero,
    this.workedMinutes = 0,
  });

  final DateTime workDate;
  final DayMode mode;
  final List<WorkSite> sites;
  final List<TodayEvent> events;
  final GeofenceDefaults defaults;
  final ShiftInfo? shift;
  final String? timeZone;
  final String? nameAr;
  final String? nameEn;

  /// Server clock minus phone clock — add to `DateTime.now()` for display times.
  final Duration serverOffset;

  /// `attendance_days.worked_minutes` as of the last event (closed in/out pairs).
  final int workedMinutes;

  /// The latest accepted or pending check-in, if any.
  TodayEvent? get lastInEvent {
    final ins = events.where((e) => e.kind == 'in' && (e.result == 'accepted' || e.result == 'pending_exception'));
    if (ins.isEmpty) return null;
    return ins.reduce((a, b) => a.serverTime.isAfter(b.serverTime) ? a : b);
  }

  /// The first accepted or pending check-in today.
  DateTime? get firstIn {
    final ins = events.where((e) => e.kind == 'in' && (e.result == 'accepted' || e.result == 'pending_exception'));
    if (ins.isEmpty) return null;
    return ins.map((e) => e.serverTime).reduce((a, b) => a.isBefore(b) ? a : b);
  }

  /// The last accepted/pending check-out today.
  DateTime? get lastOut {
    final outs = events.where((e) => e.kind == 'out' && (e.result == 'accepted' || e.result == 'pending_exception'));
    if (outs.isEmpty) return null;
    return outs.map((e) => e.serverTime).reduce((a, b) => a.isAfter(b) ? a : b);
  }

  /// Worked so far: closed pairs + the open stretch since the last check-in.
  int workedAt(DateTime instant) {
    final open = phase == DayPhase.checkedIn ? lastIn : null;
    final running = open == null ? 0 : instant.difference(open).inMinutes;
    return workedMinutes + (running < 0 ? 0 : running);
  }

  DayPhase get phase => dayPhase(events).phase;
  DateTime? get lastIn => dayPhase(events).lastIn;
}
