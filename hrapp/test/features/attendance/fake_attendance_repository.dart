import 'package:flutter_riverpod/misc.dart';
import 'package:hrapp/core/connectivity/connectivity.dart';
import 'package:hrapp/core/failures/failure.dart';
import 'package:hrapp/core/location/location_permission.dart';
import 'package:hrapp/core/location/location_service.dart';
import 'package:hrapp/core/models/models.dart';
import 'package:hrapp/features/attendance/data/attendance_repository.dart';
import 'package:hrapp/features/attendance/domain/today.dart';

/// Seed-like today: Ahmed, hybrid → office on Thursday 3 Dec, HQ circle 100 m, morning shift 09:00–17:00.
const hq = WorkSite(
  id: 'hq',
  nameAr: 'مقر الشركة، القاهرة الجديدة',
  nameEn: 'HQ, New Cairo',
  lat: 30.0074,
  lng: 31.4913,
  radiusM: 100,
);

TodayContext sampleToday({
  DayMode mode = DayMode.office,
  List<WorkSite> sites = const [hq],
  List<TodayEvent> events = const [],
  ShiftInfo? shift = const ShiftInfo(nameAr: 'وردية الصباح', nameEn: 'Morning shift', start: 540, end: 1020),
}) => TodayContext(
  workDate: DateTime.utc(2026, 12, 3),
  mode: mode,
  sites: sites,
  events: events,
  defaults: const GeofenceDefaults(),
  shift: shift,
  timeZone: 'Africa/Cairo',
  nameAr: 'أحمد سمير',
  nameEn: 'Ahmed Samir',
);

class FakeAttendanceRepository implements AttendanceRepository {
  FakeAttendanceRepository({TodayContext? today, this.todayFailure}) : todayValue = today ?? sampleToday();

  TodayContext todayValue;
  Failure? todayFailure;
  int todayCalls = 0;
  final List<CheckRequest> checks = [];
  Result<CheckReceipt>? nextCheck;

  @override
  Future<Result<TodayContext>> today() async {
    todayCalls++;
    final f = todayFailure;
    return f == null ? Ok(todayValue) : Err(f);
  }

  @override
  Future<Result<CheckReceipt>> check(CheckRequest request) async {
    checks.add(request);
    return nextCheck ?? const Err(UnknownFailure('no stub'));
  }

  @override
  Future<Result<Duration>> serverOffset() async => const Ok(Duration.zero);
}

/// Overrides so the real Home tab can render in app-level tests (router, shell).
List<Override> homeOverrides([FakeAttendanceRepository? repo]) => [
  attendanceRepositoryProvider.overrideWithValue(repo ?? FakeAttendanceRepository()),
  isOnlineProvider.overrideWith((_) => Stream.value(true)),
];

class _NoGate implements LocationPermissionGateway {
  @override
  Future<LocationAccess> current() async => LocationAccess.granted;
  @override
  Future<LocationAccess> request() async => LocationAccess.granted;
  @override
  Future<void> openSettings() async {}
}

/// Returns [next] for each read and counts reads.
class FakeLocationService extends LocationService {
  FakeLocationService(this.next) : super(permission: _NoGate());

  Result<LocationFix> next;
  int reads = 0;

  @override
  Future<Result<LocationFix>> readOnce() async {
    reads++;
    return next;
  }
}

/// A fix [northM] metres north of HQ.
LocationFix fixNorthOfHq(double northM, {double accuracyM = 8}) => LocationFix(
  lat: hq.lat + northM / 111195,
  lng: hq.lng,
  accuracyM: accuracyM,
  isMocked: false,
  capturedAt: DateTime.utc(2026, 12, 3, 6, 42),
);

Map<String, dynamic> receiptJson({String result = 'accepted', String? reason, String kind = 'in'}) => {
  'event_id': 'e1',
  'kind': kind,
  'result': result,
  'reject_reason': reason,
  'server_time': '2026-12-03T06:42:10Z',
  'effective_time': '2026-12-03T06:42:10Z',
  'work_date': '2026-12-03',
  'distance_m': 380.0,
  'accuracy_m': 8,
  'site': {'id': 'hq', 'name_ar': hq.nameAr, 'radius_m': 100},
};
