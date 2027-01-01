-- ============================================================================
-- Migration: 202701010001_add_leap_execom.sql
-- Purpose:   Allow 'leap' seniority value in public.execom_members so Leap
--            Execom members can be managed from the Members section of the
--            Admin Portal.
-- ============================================================================

begin;

alter table public.execom_members drop constraint if exists execom_members_seniority_check;

-- Also drop any auto-named check constraint referencing the seniority column
do $$
declare
  c_name text;
begin
  for c_name in
    select conname
    from pg_constraint
    where conrelid = 'public.execom_members'::regclass
      and contype = 'c'
      and pg_get_constraintdef(oid) ilike '%seniority%'
  loop
    execute format('alter table public.execom_members drop constraint %I', c_name);
  end loop;
end;
$$;

alter table public.execom_members
  add constraint execom_members_seniority_check
  check (seniority in ('senior', 'junior', 'faculty', 'leap'));

commit;
