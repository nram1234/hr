-- A-02 · Enums shared by every module (values = JSON values used by both apps).

create type public.work_type      as enum ('office', 'remote', 'field', 'hybrid');
create type public.app_role       as enum ('employee', 'team_lead', 'project_manager', 'hr', 'company_admin', 'executive');
create type public.day_status     as enum ('present', 'late', 'absent', 'leave', 'remote', 'field', 'holiday', 'half_day', 'weekend', 'pending');
create type public.check_method   as enum ('gps', 'qr', 'wifi', 'manual');
create type public.event_result   as enum ('accepted', 'rejected', 'pending_exception');
create type public.request_status as enum ('pending_manager', 'pending_hr', 'approved', 'rejected', 'cancelled');
create type public.cycle_type     as enum ('monthly', 'annual', 'project');
create type public.cycle_stage    as enum ('open', 'self', 'manager', 'calibration', 'published', 'closed');
