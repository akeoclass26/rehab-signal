-- "내가 추가한 기록 모두 지우기": 로그인한(익명 포함) 본인의 운동 기록·통증 기록·조절된 운동량·보상을 지우고 포인트를 0으로 돌려요.
-- 체험(가상) 사용자의 데이터는 지울 수 없어요. 알림과 시작 단계 같은 설정은 그대로 둬요.
create or replace function public.reset_my_records() returns jsonb
language plpgsql security definer set search_path = '' as $$
declare
  uid uuid := auth.uid();
  n int;
begin
  if uid is null then raise exception 'not signed in' using errcode = '42501'; end if;
  if exists (select 1 from public.profiles where id = uid and is_demo) then
    raise exception 'demo profile is read-only' using errcode = '42501';
  end if;
  delete from public.workout_sessions where user_id = uid;  -- pain_records는 cascade로 함께 지워져요
  get diagnostics n = row_count;
  delete from public.user_plans where user_id = uid;
  delete from public.rewards where user_id = uid;
  update public.profiles set total_points = 0 where id = uid;
  return jsonb_build_object('deleted_sessions', n);
end $$;
revoke execute on function public.reset_my_records() from public, anon;
grant execute on function public.reset_my_records() to authenticated;
