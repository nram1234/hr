-- W-34 hardening · Evaluators save drafts (scores, notes, development plan) through PostgREST, but submitting —
-- status, submitted_at and the computed total — only happens in submit_evaluation (auto scores, validation,
-- weighted total). A-14 had granted status/total/submitted_at too, which let a form be "submitted" with any total.
revoke update on public.evaluations from authenticated;
grant update (scores, notes, development_plan) on public.evaluations to authenticated;
