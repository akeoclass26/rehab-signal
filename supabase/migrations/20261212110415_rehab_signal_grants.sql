grant usage on schema public to anon, authenticated;
grant select on public.profiles, public.exercises, public.user_plans, public.workout_sessions,
  public.pain_records, public.rewards, public.reminders to anon, authenticated;
grant update (nickname, age_group, start_level) on public.profiles to authenticated;
grant delete on public.workout_sessions to authenticated;
grant insert (user_id, remind_time, days, enabled), update (remind_time, days, enabled), delete on public.reminders to authenticated;
grant usage on sequence public.reminders_id_seq to authenticated;
