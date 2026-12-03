import '../../../core/models/models.dart';
import '../../attendance/data/attendance_admin.dart';

/// Pure report builders (unit-tested). Inputs come from shared providers.

class DeptLateness {
  DeptLateness(this.departmentId);
  final String? departmentId;
  int employees = 0, lateMinutes = 0, absentDays = 0, lateDays = 0;
  double get lateMinutesPerEmployee => employees == 0 ? 0 : lateMinutes / employees;
}

List<DeptLateness> latenessByDepartment(List<MonthRow> rows, Map<String, DirectoryEntry> people) {
  final out = <String?, DeptLateness>{};
  for (final r in rows) {
    final dept = people[r.employeeId]?.departmentId;
    final d = out.putIfAbsent(dept, () => DeptLateness(dept));
    d.employees++;
    d.lateMinutes += r.lateMinutes;
    d.absentDays += r.absent;
    d.lateDays += r.lateDays;
  }
  return out.values.toList()..sort((a, b) => b.lateMinutesPerEmployee.compareTo(a.lateMinutesPerEmployee));
}

List<MonthRow> filterRows(List<MonthRow> rows, Map<String, DirectoryEntry> people, {String? departmentId, WorkType? type}) => [
      for (final r in rows)
        if ((departmentId == null || people[r.employeeId]?.departmentId == departmentId) && (type == null || people[r.employeeId]?.workType == type)) r,
    ];

class BalanceRow {
  BalanceRow(this.employeeId);
  final String employeeId;
  final Map<String, LeaveBalance> byType = {};
}

List<BalanceRow> balancesByEmployee(List<LeaveBalance> balances) {
  final out = <String, BalanceRow>{};
  for (final b in balances) {
    out.putIfAbsent(b.employeeId, () => BalanceRow(b.employeeId)).byType[b.leaveTypeId] = b;
  }
  return out.values.toList();
}
