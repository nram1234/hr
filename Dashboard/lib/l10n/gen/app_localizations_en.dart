// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'HR SaaS';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonAll => 'All';

  @override
  String get commonSave => 'Save changes';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonApprove => 'Approve';

  @override
  String get commonReject => 'Reject';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonClose => 'Close';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonAdd => 'Add';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonView => 'View';

  @override
  String get commonNext => 'Next';

  @override
  String get commonBack => 'Back';

  @override
  String get commonExportExcel => 'Export Excel';

  @override
  String get commonExportPdf => 'Export PDF';

  @override
  String get commonAllBranches => 'All branches';

  @override
  String get commonAllDepartments => 'All departments';

  @override
  String get commonAllTypes => 'All types';

  @override
  String get commonLoading => 'Loading…';

  @override
  String get commonEmpty => 'Nothing here yet';

  @override
  String get commonErrorTitle => 'Something went wrong';

  @override
  String get commonErrorBody =>
      'We couldn\'t load the data. Check your connection and try again.';

  @override
  String get commonNoAccessTitle => 'You don\'t have access here';

  @override
  String get commonNoAccessBody =>
      'This page is for HR and management. Ask your company admin if you need access.';

  @override
  String get commonOffline => 'You\'re offline';

  @override
  String get commonNote => 'Note';

  @override
  String get commonReason => 'Reason';

  @override
  String get commonOptional => 'Optional';

  @override
  String get commonRequired => 'Required';

  @override
  String get commonYes => 'Yes';

  @override
  String get commonNo => 'No';

  @override
  String commonMinutesShort(Object n) {
    return '$n min';
  }

  @override
  String commonMetersShort(Object n) {
    return '$n m';
  }

  @override
  String commonHoursShort(Object n) {
    return '$n h';
  }

  @override
  String commonDaysCount(Object n) {
    return '$n days';
  }

  @override
  String commonShowingRange(Object from, Object to, Object total) {
    return 'Showing $from–$to of $total';
  }

  @override
  String get commonRowsPerPage => 'Rows per page';

  @override
  String commonLastUpdated(Object time) {
    return 'Last updated $time';
  }

  @override
  String get commonLanguage => 'Language';

  @override
  String get commonLanguageToggle => 'العربية';

  @override
  String get commonTheme => 'Theme';

  @override
  String get commonThemeSystem => 'System';

  @override
  String get commonThemeLight => 'Light';

  @override
  String get commonThemeDark => 'Dark';

  @override
  String get commonSignOut => 'Sign out';

  @override
  String get navMainMenu => 'Main menu';

  @override
  String get navOverview => 'Overview';

  @override
  String get navEmployees => 'Employees';

  @override
  String get navAttendance => 'Attendance';

  @override
  String get navLeaves => 'Leaves';

  @override
  String get navProjects => 'Projects & timesheets';

  @override
  String get navEvaluations => 'Evaluations';

  @override
  String get navReports => 'Reports';

  @override
  String get navSettings => 'Settings';

  @override
  String get navTenants => 'Companies';

  @override
  String get navPlans => 'Plans & subscriptions';

  @override
  String get navUsage => 'Usage';

  @override
  String get navSupport => 'Support';

  @override
  String get navSaPanel => 'Product owner panel';

  @override
  String get navProductTeam => 'Product team';

  @override
  String get navComingSoon => 'Soon';

  @override
  String get roleEmployee => 'Employee';

  @override
  String get roleTeamLead => 'Team lead';

  @override
  String get roleProjectManager => 'Project manager';

  @override
  String get roleHr => 'HR';

  @override
  String get roleCompanyAdmin => 'Company admin';

  @override
  String get roleExecutive => 'Executive';

  @override
  String get roleSuperAdmin => 'Super Admin';

  @override
  String get statusPresent => 'Present';

  @override
  String get statusLate => 'Late';

  @override
  String get statusAbsent => 'Absent';

  @override
  String get statusLeave => 'On leave';

  @override
  String get statusRemote => 'Remote';

  @override
  String get statusField => 'Field';

  @override
  String get statusHoliday => 'Holiday';

  @override
  String get statusHalfDay => 'Half day';

  @override
  String get statusWeekend => 'Weekend';

  @override
  String get statusNotYet => 'Not checked in';

  @override
  String get statusMissingOut => 'Missing check-out';

  @override
  String get statusOnTime => 'On time';

  @override
  String get statusOutOfZone => 'Out of zone';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusLateUpload => 'Late upload';

  @override
  String get statusPendingManager => 'With manager';

  @override
  String get statusPendingHr => 'Manager approved · awaiting HR';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusRequestRejected => 'Rejected';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get workTypeOffice => 'Office';

  @override
  String get workTypeRemote => 'Remote';

  @override
  String get workTypeField => 'Field';

  @override
  String get workTypeHybrid => 'Hybrid';

  @override
  String get authTitle => 'Sign in';

  @override
  String get authSubtitle => 'HR dashboard';

  @override
  String get authCompanyCode => 'Company code';

  @override
  String get authCompanyCodeHint => 'e.g. NILE-TECH';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authSignIn => 'Sign in';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authResetSent => 'We emailed you a link to reset your password.';

  @override
  String get authErrorCompanyNotFound =>
      'This company code doesn\'t exist or the company is suspended.';

  @override
  String get authErrorInvalidCredentials => 'Wrong email or password.';

  @override
  String get authErrorWrongCompany =>
      'This account doesn\'t belong to this company.';

  @override
  String get authErrorGeneric => 'We couldn\'t sign you in. Please try again.';

  @override
  String get authSuperAdminLink => 'Product owner sign in';

  @override
  String get authSetPasswordTitle => 'Choose a password';

  @override
  String get authSetPasswordAction => 'Save and continue';

  @override
  String get authPasswordTooShort => 'Password must be at least 8 characters.';

  @override
  String get authSessionExpired =>
      'Your session expired. Please sign in again.';

  @override
  String get overviewTitle => 'Today';

  @override
  String get overviewSearchEmployee => 'Search employees';

  @override
  String overviewOfEmployees(Object n) {
    return 'of $n employees';
  }

  @override
  String overviewAvgLate(Object n) {
    return 'avg $n min';
  }

  @override
  String overviewRemoteWithPlan(Object n) {
    return '$n sent today\'s plan';
  }

  @override
  String overviewFieldVisits(Object n) {
    return '$n visits in progress';
  }

  @override
  String overviewSickLeave(Object n) {
    return '$n sick';
  }

  @override
  String get overviewAbsentNoPermission => 'without leave';

  @override
  String get overviewNotYetHint => 'shift still running';

  @override
  String get overviewBranchMap => 'Last check-in locations';

  @override
  String get overviewOpenFullMap => 'Open full map';

  @override
  String get overviewBranchMapA11y =>
      'Map of branches with people present at each';

  @override
  String get overviewAlerts => 'Alerts';

  @override
  String overviewAlertsNew(Object n) {
    return '$n new';
  }

  @override
  String get overviewAlertMock => 'Possible location spoofing';

  @override
  String overviewAlertMockBody(Object name, Object time) {
    return '$name\'s device reported a mock location at $time — the check-in was rejected.';
  }

  @override
  String get overviewAlertAbsence => 'Repeated absence';

  @override
  String overviewAlertAbsenceBody(Object name, Object n) {
    return '$name was absent $n days in the last 10 working days.';
  }

  @override
  String get overviewAlertDevice => 'Device change request';

  @override
  String overviewAlertDeviceBody(Object name) {
    return '$name wants to bind a new phone.';
  }

  @override
  String get overviewNoAlerts => 'No alerts today';

  @override
  String get overviewPending => 'Waiting for you';

  @override
  String get overviewPendingLeaves => 'Leave requests';

  @override
  String get overviewPendingRegularizations => 'Attendance corrections';

  @override
  String get overviewPendingExceptions => 'Location exceptions';

  @override
  String get overviewPendingTimesheets => 'Timesheets to review';

  @override
  String get overviewPendingDevices => 'Devices to approve';

  @override
  String get overviewTrend => 'Attendance · last 14 working days';

  @override
  String overviewTrendSummary(Object days, Object onTime, Object late) {
    return 'Last $days working days: on average $onTime on time and $late late per day.';
  }

  @override
  String get overviewFieldVisitsLabel => 'Field visits';

  @override
  String get employeesTitle => 'Employees';

  @override
  String employeesSubtitle(Object n, Object branches, Object departments) {
    return '$n employees · $branches branches · $departments departments';
  }

  @override
  String get employeesImport => 'Import from Excel';

  @override
  String get employeesInvite => 'Invite by email';

  @override
  String get employeesAdd => 'Add employee';

  @override
  String get employeesSearchHint => 'Name, email or employee number';

  @override
  String get employeesType => 'Employee type';

  @override
  String get employeesColEmployee => 'Employee';

  @override
  String get employeesColDepartment => 'Department';

  @override
  String get employeesColManager => 'Manager';

  @override
  String get employeesColType => 'Type';

  @override
  String get employeesColShift => 'Shift';

  @override
  String get employeesColToday => 'Today';

  @override
  String get employeesColDevice => 'Device';

  @override
  String get employeesColBranch => 'Branch';

  @override
  String get employeesDevicePending => 'Change request pending';

  @override
  String get employeesDeviceNone => 'No device';

  @override
  String get employeesDeviceMock => 'Mock attempt';

  @override
  String get employeesInvited => 'Invited';

  @override
  String get employeesEmpty => 'No employees match these filters';

  @override
  String get employeesFormTitleNew => 'New employee';

  @override
  String get employeesFormTitleEdit => 'Edit employee';

  @override
  String get employeesFieldNameAr => 'Name (Arabic)';

  @override
  String get employeesFieldNameEn => 'Name (English)';

  @override
  String get employeesFieldEmail => 'Email';

  @override
  String get employeesFieldPhone => 'Phone';

  @override
  String get employeesFieldEmployeeNo => 'Employee number';

  @override
  String get employeesFieldJobTitle => 'Job title';

  @override
  String get employeesFieldHiredAt => 'Hire date';

  @override
  String get employeesFieldWorkType => 'Work type';

  @override
  String get employeesFieldHybridSchedule => 'Hybrid schedule';

  @override
  String get employeesFieldSites => 'Allowed sites';

  @override
  String get employeesFieldStatus => 'Status';

  @override
  String get employeesEmailOrPhone => 'Email or phone is required';

  @override
  String get employeesInvalidEmail => 'Invalid email';

  @override
  String get employeesSaved => 'Saved';

  @override
  String employeesInviteSent(Object n) {
    return '$n invites sent';
  }

  @override
  String get employeesInviteUnavailable =>
      'Sending invites isn\'t available on the server yet. Employees were saved and are waiting for their invite.';

  @override
  String get employeesStatusActive => 'Active';

  @override
  String get employeesStatusInvited => 'Invited';

  @override
  String get employeesStatusSuspended => 'Suspended';

  @override
  String get employeesStatusTerminated => 'Terminated';

  @override
  String get employeesHybridOffice => 'Office';

  @override
  String get employeesHybridRemote => 'Home';

  @override
  String get importTitle => 'Import employees from Excel';

  @override
  String get importStep1 => 'Download the template';

  @override
  String get importStep2 => 'Upload the file';

  @override
  String get importStep3 => 'Review and import';

  @override
  String get importDownloadTemplate => 'Download template';

  @override
  String get importPickFile => 'Choose an .xlsx file';

  @override
  String importRows(Object n) {
    return '$n rows';
  }

  @override
  String importValid(Object n) {
    return '$n valid';
  }

  @override
  String importErrors(Object n) {
    return '$n errors';
  }

  @override
  String importCommit(Object n) {
    return 'Import $n employees';
  }

  @override
  String importDone(Object n) {
    return '$n employees added';
  }

  @override
  String get importFixErrors =>
      'Fix the errors in the file and upload it again.';

  @override
  String importRow(Object n) {
    return 'Row $n';
  }

  @override
  String get importErrRequired => 'required';

  @override
  String get importErrEmailOrPhone => 'email or phone required';

  @override
  String get importErrInvalid => 'invalid value';

  @override
  String get importErrDuplicate => 'duplicate';

  @override
  String get importErrNotFound => 'not found';

  @override
  String get importSendInvites => 'Send invites now';

  @override
  String profileManager(Object name) {
    return 'Manager: $name';
  }

  @override
  String profileHiredSince(Object date) {
    return 'Hired $date';
  }

  @override
  String get profileResetDevice => 'Reset device binding';

  @override
  String get profileResetDeviceConfirm =>
      'The current phone will be unbound and the next sign-in binds a new one. Continue?';

  @override
  String get profileResetDeviceDone => 'Device binding reset';

  @override
  String get profileEdit => 'Edit details';

  @override
  String get profileTabOverview => 'Overview';

  @override
  String get profileTabAttendance => 'Attendance';

  @override
  String get profileTabLeaves => 'Leaves';

  @override
  String get profileTabProjects => 'Projects';

  @override
  String get profileTabEvaluations => 'Evaluations';

  @override
  String get profileTabAudit => 'Audit log';

  @override
  String get profileRecentCheckins => 'Recent check-ins';

  @override
  String get profilePrivacyNote =>
      'Coordinates are deleted after 90 days · visible to the manager and HR only';

  @override
  String get profileColDay => 'Day';

  @override
  String get profileColIn => 'In';

  @override
  String get profileColOut => 'Out';

  @override
  String get profileColPlace => 'Place · distance';

  @override
  String get profileColMethod => 'Method';

  @override
  String get profileColStatus => 'Status';

  @override
  String get profileNoOut => 'None';

  @override
  String get profileHome => 'Home · no circle';

  @override
  String profileStatDays(Object month) {
    return 'Days present ($month)';
  }

  @override
  String get profileStatLate => 'Lateness';

  @override
  String get profileStatOvertime => 'Overtime';

  @override
  String get profileStatProjectHours => 'Project hours';

  @override
  String get profileLeavesAndEval => 'Leaves & evaluation';

  @override
  String get profileLastEvaluation => 'Last evaluation';

  @override
  String get profileProjectOngoing => 'Ongoing';

  @override
  String profileProjectScore(Object n) {
    return 'Score $n';
  }

  @override
  String get profileDevice => 'Bound device';

  @override
  String get profileApproveDevice => 'Approve the new device';

  @override
  String get attendanceTitle => 'Attendance';

  @override
  String attendanceLiveSubtitle(Object date) {
    return '$date · live';
  }

  @override
  String get attendanceTabLive => 'Live';

  @override
  String get attendanceTabMonthly => 'Monthly log';

  @override
  String get attendanceTabRegularizations => 'Corrections';

  @override
  String get attendanceTabExceptions => 'Exceptions';

  @override
  String get attendanceMapA11y => 'Map of the site circle and check-in points';

  @override
  String attendanceCircleLabel(Object site, Object r) {
    return '$site · $r m circle';
  }

  @override
  String get attendanceLegendOutRejected => 'Out of zone / rejected';

  @override
  String get attendanceMapPrivacy =>
      'Points are where people checked in — there is no continuous tracking.';

  @override
  String get attendanceFeed => 'Latest check-ins';

  @override
  String get attendanceFeedLive => 'Live';

  @override
  String get attendanceFeedEmpty => 'No check-ins yet today';

  @override
  String get attendanceFeedPendingManager => 'awaiting manager approval';

  @override
  String attendanceFeedOffline(Object captured, Object uploaded) {
    return 'captured $captured offline, uploaded $uploaded';
  }

  @override
  String get attendanceFeedMock => 'Mock location detected · rejected';

  @override
  String get attendanceFeedHome => 'Home · location recorded';

  @override
  String attendanceFromSite(Object m, Object site) {
    return '$m m from $site';
  }

  @override
  String get attendanceDecisionNote => 'Note to the employee (optional)';

  @override
  String get attendanceApproved => 'Approved';

  @override
  String get attendanceRejectedDone => 'Rejected';

  @override
  String get attendanceRegRequested => 'Requested';

  @override
  String get attendanceMonth => 'Month';

  @override
  String get attendanceColWorked => 'Worked';

  @override
  String get attendanceColLate => 'Late';

  @override
  String get attendanceColOvertime => 'Overtime';

  @override
  String get attendanceNoExceptions => 'No exceptions waiting';

  @override
  String get attendanceNoRegularizations => 'No corrections waiting';

  @override
  String get leavesTitle => 'Leaves';

  @override
  String leavesSubtitle(Object pending, Object today) {
    return '$pending requests waiting · $today on leave today';
  }

  @override
  String get leavesTabRequests => 'Requests';

  @override
  String get leavesTabBalances => 'Balances';

  @override
  String get leavesTabPolicies => 'Policies';

  @override
  String get leavesTabHolidays => 'Holidays';

  @override
  String leavesSelected(Object n) {
    return '$n selected';
  }

  @override
  String get leavesSelectedHint => '· approved by their manager';

  @override
  String get leavesApproveSelected => 'Approve selected';

  @override
  String get leavesRejectSelected => 'Reject selected';

  @override
  String get leavesColEmployee => 'Employee';

  @override
  String get leavesColTypeDuration => 'Type & length';

  @override
  String get leavesColDates => 'Dates';

  @override
  String get leavesColBalance => 'Balance';

  @override
  String get leavesColPath => 'Status';

  @override
  String get leavesColNotes => 'Notes';

  @override
  String leavesTypeDays(Object type, Object n) {
    return '$type · $n days';
  }

  @override
  String leavesCalendar(Object month) {
    return '$month calendar';
  }

  @override
  String get leavesCalendarLegend => 'People on leave';

  @override
  String leavesOnLeaveCount(Object n) {
    return '$n on leave';
  }

  @override
  String get leavesUpcomingHolidays => 'Upcoming public holidays';

  @override
  String get leavesHolidaysNote =>
      'Edited in Settings according to official decisions.';

  @override
  String leavesConflictWith(Object name, Object date) {
    return 'Overlaps with $name on $date';
  }

  @override
  String leavesBulkDone(Object done, Object skipped) {
    return '$done decided, $skipped skipped';
  }

  @override
  String get leavesNoRequests => 'No requests waiting';

  @override
  String get leavesBalanceEntitled => 'Entitled';

  @override
  String get leavesBalanceCarried => 'Carried';

  @override
  String get leavesBalanceAdjusted => 'Adjusted';

  @override
  String get leavesBalanceUsed => 'Used';

  @override
  String get leavesBalancePending => 'Pending';

  @override
  String get leavesBalanceAvailable => 'Available';

  @override
  String get leavesAdjust => 'Adjust balance';

  @override
  String get leavesAdjustHint => 'Adjustments are recorded in the audit log';

  @override
  String get leavesHolidayAdd => 'Add holiday';

  @override
  String get leavesHolidayDate => 'Date';

  @override
  String get leavesHolidayName => 'Holiday name';

  @override
  String get leavesYear => 'Year';

  @override
  String get settingsTitle => 'Settings';

  @override
  String settingsSubtitle(Object tenant) {
    return '$tenant · every change is recorded in the audit log';
  }

  @override
  String get settingsTabSites => 'Sites & geofences';

  @override
  String get settingsTabShifts => 'Shifts';

  @override
  String get settingsTabLeavePolicies => 'Leave policies';

  @override
  String get settingsTabCriteria => 'Evaluation criteria';

  @override
  String get settingsTabRoles => 'Roles & permissions';

  @override
  String get settingsTabAntiCheat => 'Anti-cheat';

  @override
  String get settingsTabAudit => 'Audit log';

  @override
  String get settingsTabCompany => 'Company profile';

  @override
  String settingsSites(Object n) {
    return 'Sites · $n';
  }

  @override
  String get settingsAddSite => '+ Site';

  @override
  String get settingsSiteBranch => 'Branch';

  @override
  String get settingsSiteClient => 'Client';

  @override
  String get settingsSiteOther => 'Other';

  @override
  String settingsSiteMeta(Object kind, Object r) {
    return '$kind · $r m';
  }

  @override
  String settingsSiteMapA11y(Object site, Object r) {
    return 'Circle around $site with a $r m radius';
  }

  @override
  String settingsRadius(Object r) {
    return 'Circle radius · $r m';
  }

  @override
  String get settingsCoordinates => 'Coordinates';

  @override
  String get settingsLatitude => 'Latitude';

  @override
  String get settingsLongitude => 'Longitude';

  @override
  String get settingsMethods => 'Allowed check-in methods';

  @override
  String get settingsMethodGps => 'GPS inside the circle';

  @override
  String get settingsMethodQr => 'QR code at the door';

  @override
  String get settingsMethodWifi => 'Company Wi-Fi';

  @override
  String get settingsOutOfZone => 'If the employee is outside the circle';

  @override
  String get settingsOutOfZoneReject => 'Reject the check-in';

  @override
  String get settingsOutOfZoneException =>
      'Accept as an exception with manager approval';

  @override
  String settingsAccuracyNote(Object m) {
    return 'GPS accuracy limit: ±$m m · the attempt is recorded either way';
  }

  @override
  String get settingsSiteName => 'Site name';

  @override
  String get settingsSiteKind => 'Type';

  @override
  String get settingsSiteClientName => 'Client name';

  @override
  String get settingsSiteActive => 'Site active';

  @override
  String get settingsDragHint => 'Tap the map to move the circle centre';

  @override
  String get settingsSaved => 'Saved';

  @override
  String get settingsShiftName => 'Shift name';

  @override
  String get settingsShiftStart => 'Start';

  @override
  String get settingsShiftEnd => 'End';

  @override
  String get settingsShiftGrace => 'Grace (minutes)';

  @override
  String get settingsShiftBreak => 'Break (minutes)';

  @override
  String get settingsShiftDays => 'Work days';

  @override
  String get settingsShiftFlexible => 'Flexible shift';

  @override
  String get settingsShiftRequired => 'Required hours per day';

  @override
  String get settingsShiftNight => 'Crosses midnight';

  @override
  String get settingsAddShift => '+ Shift';

  @override
  String get settingsLeaveTypeName => 'Type name';

  @override
  String get settingsLeaveCode => 'Code';

  @override
  String get settingsLeavePerYear => 'Days per year';

  @override
  String get settingsLeaveMonthly => 'Monthly accrual';

  @override
  String get settingsLeaveServiceTiers => 'By years of service';

  @override
  String settingsLeaveTierRow(Object years, Object days) {
    return 'After $years years: $days days';
  }

  @override
  String get settingsLeaveCarryMax => 'Max carry-over';

  @override
  String get settingsLeaveExpiry => 'Carried days expire after (months)';

  @override
  String get settingsLeaveMaxPerRequest => 'Max days per request';

  @override
  String get settingsLeavePaid => 'Paid';

  @override
  String get settingsLeaveTracksBalance => 'Has a balance';

  @override
  String get settingsLeaveAttachment => 'Needs an attachment';

  @override
  String get settingsLeaveHrApproval => 'Needs HR after the manager';

  @override
  String get settingsLeaveWeekends => 'Counts weekend days';

  @override
  String get settingsLeaveHalfDay => 'Half days allowed';

  @override
  String get settingsLeaveLawNote =>
      'These values are company policy — review them with HR/legal against the labour law.';

  @override
  String get settingsAddLeaveType => '+ Leave type';

  @override
  String get settingsRolesHint =>
      'Role changes apply at the employee\'s next sign-in.';

  @override
  String get settingsAntiCheatAccuracy => 'GPS accuracy limit (m)';

  @override
  String get settingsAntiCheatDefaultRadius => 'Default radius for new sites';

  @override
  String get settingsAntiCheatPolicy => 'Default out-of-zone policy';

  @override
  String get settingsAntiCheatOffline => 'Offline check-in window (hours)';

  @override
  String get settingsAntiCheatGrace => 'Default grace (minutes)';

  @override
  String get settingsAntiCheatRetention => 'Keep coordinates for (days)';

  @override
  String get settingsAntiCheatMock =>
      'Mock-location check-ins are always rejected and raised as alerts.';

  @override
  String get settingsAntiCheatDevice =>
      'Each employee is bound to one phone; changing it needs HR approval.';

  @override
  String get settingsCompanyName => 'Company name';

  @override
  String get settingsCompanyNameEn => 'English name';

  @override
  String get settingsCompanyTimezone => 'Time zone';

  @override
  String get settingsCompanyLocale => 'Default language';

  @override
  String get settingsCompanyWeekend => 'Weekend';

  @override
  String get settingsCompanyCode => 'Company code';

  @override
  String get settingsAuditActor => 'Who';

  @override
  String get settingsAuditAction => 'Action';

  @override
  String get settingsAuditEntity => 'On';

  @override
  String get settingsAuditAt => 'When';

  @override
  String get settingsAdminOnly => 'Only the company admin can change this.';

  @override
  String get dowSun => 'Sunday';

  @override
  String get dowMon => 'Monday';

  @override
  String get dowTue => 'Tuesday';

  @override
  String get dowWed => 'Wednesday';

  @override
  String get dowThu => 'Thursday';

  @override
  String get dowFri => 'Friday';

  @override
  String get dowSat => 'Saturday';

  @override
  String get dowShortSun => 'S';

  @override
  String get dowShortMon => 'M';

  @override
  String get dowShortTue => 'T';

  @override
  String get dowShortWed => 'W';

  @override
  String get dowShortThu => 'T';

  @override
  String get dowShortFri => 'F';

  @override
  String get dowShortSat => 'S';

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsSubtitle =>
      'Pick a report, set filters, export to Excel or PDF';

  @override
  String get reportsMonthlyAttendance => 'Monthly attendance';

  @override
  String get reportsMonthlyAttendanceDesc => 'Days and hours per employee';

  @override
  String get reportsLateAbsence => 'Lateness & absence';

  @override
  String get reportsLateAbsenceDesc => 'By department and period';

  @override
  String get reportsOvertime => 'Overtime';

  @override
  String get reportsOvertimeDesc => 'For payroll · Excel';

  @override
  String get reportsLeaveBalances => 'Leave balances';

  @override
  String get reportsLeaveBalancesDesc => 'Used and remaining';

  @override
  String get reportsProjectHours => 'Project hours';

  @override
  String get reportsProjectHoursDesc => 'Utilisation per project';

  @override
  String get reportsEvaluations => 'Evaluation distribution';

  @override
  String get reportsEvaluationsDesc => 'Monthly and annual';

  @override
  String get reportsTurnover => 'Turnover';

  @override
  String get reportsTurnoverDesc => 'Joiners and leavers';

  @override
  String get reportsLateMinutesPerEmployee => 'Late minutes per employee';

  @override
  String get reportsAbsenceDays => 'Absence days';

  @override
  String get reportsKeyInsight => 'Key insight:';

  @override
  String get reportsPhase2 => 'Coming in phase 2';

  @override
  String get reportsColEmployee => 'Employee';

  @override
  String get reportsColDepartment => 'Department';

  @override
  String get reportsColPresentDays => 'Days present';

  @override
  String get reportsColLateDays => 'Late days';

  @override
  String get reportsColLateMinutes => 'Late minutes';

  @override
  String get reportsColAbsentDays => 'Absent days';

  @override
  String get reportsColLeaveDays => 'Leave days';

  @override
  String get reportsColWorkedHours => 'Worked hours';

  @override
  String get reportsColOvertimeHours => 'Overtime hours';

  @override
  String get reportsColLeaveType => 'Leave type';

  @override
  String get reportsExported => 'File downloaded';

  @override
  String get saTenantsTitle => 'Companies';

  @override
  String get saTenantsSubtitle => 'Every company is an isolated tenant';

  @override
  String get saAddTenant => 'Add company';

  @override
  String get saSearchHint => 'Company name or code';

  @override
  String get saStatusActive => 'Active';

  @override
  String get saStatusTrial => 'Trial';

  @override
  String get saStatusPastDue => 'Past due';

  @override
  String get saStatusSuspended => 'Suspended';

  @override
  String get saStatusCancelled => 'Cancelled';

  @override
  String get saColCompany => 'Company';

  @override
  String get saColPlan => 'Plan';

  @override
  String get saColEmployees => 'Employees';

  @override
  String get saColStatus => 'Status';

  @override
  String get saColRenewal => 'Renewal';

  @override
  String get saManage => 'Manage';

  @override
  String saSeatsOf(Object used, Object seats) {
    return '$used of $seats';
  }

  @override
  String get saKpiActive => 'Active companies';

  @override
  String saKpiActiveNew(Object n) {
    return '+$n this month';
  }

  @override
  String get saKpiTrial => 'In trial';

  @override
  String saKpiTrialEnding(Object n) {
    return '$n ending this week';
  }

  @override
  String get saKpiEmployees => 'Total employees';

  @override
  String get saKpiEmployeesHint => 'across all companies';

  @override
  String get saKpiPastDue => 'Past due';

  @override
  String saTrialEnds(Object date) {
    return 'Trial ends $date';
  }

  @override
  String get saDetailUsage => 'Usage · last 90 days';

  @override
  String get saDetailGrants => 'Support access';

  @override
  String get saDetailNoGrants =>
      'No support access granted — employee data is not visible.';

  @override
  String get saDetailSuspend => 'Suspend company';

  @override
  String get saDetailActivate => 'Activate company';

  @override
  String get saDetailChangePlan => 'Change plan';

  @override
  String get saDetailSeats => 'Seats';

  @override
  String get saCreateTitle => 'New company';

  @override
  String get saCreateName => 'Company name';

  @override
  String get saCreateCode => 'Company code';

  @override
  String get saCreateCountry => 'Country';

  @override
  String get saCreateAdminName => 'Company admin name';

  @override
  String get saCreateAdminEmail => 'Company admin email';

  @override
  String get saCreateTrialDays => 'Trial days';

  @override
  String saCreated(Object code) {
    return 'Company $code created';
  }

  @override
  String saCountsEmployees(Object n) {
    return '$n employees';
  }

  @override
  String saCountsSites(Object n) {
    return '$n sites';
  }

  @override
  String saCountsCheckins(Object n) {
    return '$n check-ins in 7 days';
  }

  @override
  String get evalGroupProjects => 'Project performance';

  @override
  String get evalGroupKpis => 'KPIs';

  @override
  String get evalGroupDiscipline => 'Discipline';

  @override
  String get evalGroupBehavior => 'Behaviour & teamwork';

  @override
  String get settingsLeaveTierYears => 'After years of service';

  @override
  String reportsInsightLateness(Object dept, Object minutes) {
    return '$dept has the most lateness: $minutes minutes per employee this month.';
  }

  @override
  String get reportsNoDepartment => 'No department';

  @override
  String reportsUsedOfAvailable(Object used, Object available) {
    return '$used used · $available left';
  }

  @override
  String get saCountryEG => 'Egypt';

  @override
  String get saCountrySA => 'Saudi Arabia';

  @override
  String get saCountryAE => 'UAE';

  @override
  String get saCountryKW => 'Kuwait';

  @override
  String get saCountryQA => 'Qatar';

  @override
  String get saCountryBH => 'Bahrain';

  @override
  String get saCountryOM => 'Oman';

  @override
  String get saCountryJO => 'Jordan';

  @override
  String saRenewsOn(Object date) {
    return 'Renews $date';
  }

  @override
  String get saSuspended => 'Suspended';

  @override
  String get saInviteAdmin => 'Send the admin invite';

  @override
  String get saKpiOpenTickets => 'Open support tickets';
}
