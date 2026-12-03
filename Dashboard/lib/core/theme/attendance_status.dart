import 'package:flutter/material.dart';

import 'hr_colors.dart';

/// The day/attendance states from the analysis (4.1). UI rule: always render
/// a dot + the word — never color alone.
enum AttendanceStatus {
  present('حاضر', 'Present'),
  delayed('متأخر', 'Late'),
  absent('غائب', 'Absent'),
  leave('إجازة', 'On leave'),
  remote('عن بعد', 'Remote'),
  field('مهمة خارجية', 'Field'),
  holiday('عطلة رسمية', 'Holiday'),
  halfDay('نصف يوم', 'Half day');

  const AttendanceStatus(this.labelAr, this.labelEn);
  final String labelAr;
  final String labelEn;

  /// (dot, background, text) colors for chips.
  ({Color dot, Color bg, Color fg}) colors(HrColors c) => switch (this) {
        present => (dot: c.present, bg: c.presentBg, fg: c.presentText),
        delayed => (dot: c.delay, bg: c.delayBg, fg: c.delayText),
        absent => (dot: c.absent, bg: c.absentBg, fg: c.absentText),
        leave || halfDay => (dot: c.leave, bg: c.leaveBg, fg: c.leaveText),
        remote => (dot: c.remote, bg: c.remoteBg, fg: c.remoteText),
        field => (dot: c.field, bg: c.fieldBg, fg: c.fieldText),
        holiday => (dot: c.holiday, bg: c.holidayBg, fg: c.holidayText),
      };
}
