-- Timeslot (1-5) for MMC Calendar entries.
--
-- null = no slot set yet. 1-5 = which posting slot the entry uses
-- (used mainly for social and email). Ordinal, not a quality score.
--
-- Run in Supabase Studio -> SQL Editor. Safe to re-run.
-- If you already created "star_rating" from an earlier draft, this
-- carries its values over and drops the old column.

begin;

alter table tasks
  add column if not exists time_slot smallint;

do $$
begin
  if exists (
    select 1
    from information_schema.columns
    where table_schema = 'public'
      and table_name = 'tasks'
      and column_name = 'star_rating'
  ) then
    update tasks set time_slot = star_rating where time_slot is null;
    alter table tasks drop column star_rating;
  end if;
end $$;

alter table tasks
  drop constraint if exists tasks_time_slot_check;

alter table tasks
  add constraint tasks_time_slot_check
  check (time_slot is null or (time_slot >= 1 and time_slot <= 5));

commit;

-- Optional check:
-- select time_slot, count(*) from tasks group by time_slot order by time_slot;
