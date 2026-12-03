import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/models/models.dart';
import '../../../core/supabase/supabase.dart';
import '../../auth/presentation/session_provider.dart';
import '../../employees/data/profile_repository.dart';

/// Today's check-ins for the live board: events (no coordinates) + coordinates from the privacy view + day statuses.
class LiveBoard {
  const LiveBoard({required this.events, required this.locations, required this.dayStatus, required this.updatedAt});
  final List<AttendanceEvent> events; // newest first
  final Map<String, AttendanceLocation> locations; // event id → coords
  final Map<String, DayStatus> dayStatus; // employee id → today's status
  final DateTime updatedAt;
}

abstract interface class LiveBoardSource {
  Future<LiveBoard> load(DateTime day);
  /// Calls [onChange] whenever an attendance row of the tenant changes. Returns a disposer.
  void Function() subscribe(String tenantId, void Function() onChange);
}

class SupabaseLiveBoardSource implements LiveBoardSource {
  SupabaseLiveBoardSource(this._db);
  final SupabaseClient _db;

  @override
  Future<LiveBoard> load(DateTime day) async {
    final iso = Fmt.dateIso(day);
    final events = (await _db.from('attendance_events').select(eventColumns).eq('work_date', iso).order('server_time', ascending: false).limit(500))
        .map(AttendanceEvent.fromJson)
        .toList();
    final locs = (await _db.from('attendance_event_locations').select().eq('work_date', iso)).map(AttendanceLocation.fromJson);
    final days = await _db.from('attendance_days').select('employee_id,status').eq('work_date', iso);
    return LiveBoard(
      events: events,
      locations: {for (final l in locs) l.id: l},
      dayStatus: {for (final d in days) d['employee_id'] as String: _status(d['status'] as String)},
      updatedAt: DateTime.now(),
    );
  }

  static DayStatus _status(String s) => switch (s) {
        'half_day' => DayStatus.halfDay,
        _ => DayStatus.values.where((v) => v.name == s).firstOrNull ?? DayStatus.pending,
      };

  @override
  void Function() subscribe(String tenantId, void Function() onChange) {
    final filter = PostgresChangeFilter(type: PostgresChangeFilterType.eq, column: 'tenant_id', value: tenantId);
    final channel = _db
        .channel('live-attendance-$tenantId')
        .onPostgresChanges(event: PostgresChangeEvent.all, schema: 'public', table: 'attendance_events', filter: filter, callback: (_) => onChange())
        .onPostgresChanges(event: PostgresChangeEvent.all, schema: 'public', table: 'attendance_days', filter: filter, callback: (_) => onChange())
        .subscribe();
    return () => _db.removeChannel(channel);
  }
}

final liveBoardSourceProvider = Provider<LiveBoardSource>((ref) => SupabaseLiveBoardSource(ref.watch(supabaseProvider)));

/// Live board: loads today's data and refreshes (debounced) on Realtime changes; the channel is removed on dispose.
final liveBoardProvider = AsyncNotifierProvider.autoDispose<LiveBoardController, LiveBoard>(LiveBoardController.new);

class LiveBoardController extends AsyncNotifier<LiveBoard> {
  Timer? _debounce;

  @override
  Future<LiveBoard> build() async {
    final session = ref.watch(sessionProvider);
    final source = ref.watch(liveBoardSourceProvider);
    if (session?.tenantId != null) {
      final dispose = source.subscribe(session!.tenantId!, _scheduleRefresh);
      ref.onDispose(() {
        _debounce?.cancel();
        dispose();
      });
    }
    return source.load(DateTime.now());
  }

  void _scheduleRefresh() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 600), () async {
      final next = await AsyncValue.guard(() => ref.read(liveBoardSourceProvider).load(DateTime.now()));
      if (next.hasValue) state = next;
    });
  }
}
