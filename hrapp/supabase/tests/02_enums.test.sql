-- A-02 · Enums exist with exactly the agreed values (order matters for comparisons).
begin;
select plan(8);

select enum_has_labels('public', 'work_type', array['office','remote','field','hybrid']);
select enum_has_labels('public', 'app_role', array['employee','team_lead','project_manager','hr','company_admin','executive']);
select enum_has_labels('public', 'day_status', array['present','late','absent','leave','remote','field','holiday','half_day','weekend','pending']);
select enum_has_labels('public', 'check_method', array['gps','qr','wifi','manual']);
select enum_has_labels('public', 'event_result', array['accepted','rejected','pending_exception']);
select enum_has_labels('public', 'request_status', array['pending_manager','pending_hr','approved','rejected','cancelled']);
select enum_has_labels('public', 'cycle_type', array['monthly','annual','project']);
select enum_has_labels('public', 'cycle_stage', array['open','self','manager','calibration','published','closed']);

select * from finish();
rollback;
