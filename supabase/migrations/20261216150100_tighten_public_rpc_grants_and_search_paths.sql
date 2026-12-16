-- Restrict direct client execution of trigger/event-trigger functions.
revoke execute on function public.check_reply() from public, anon, authenticated;
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.notify_on_comment() from public, anon, authenticated;
revoke execute on function public.notify_on_follow() from public, anon, authenticated;
revoke execute on function public.notify_on_like() from public, anon, authenticated;
revoke execute on function public.on_block() from public, anon, authenticated;
revoke execute on function public.pulse_ai_notify_approved_content() from public, anon, authenticated;
revoke execute on function public.set_post_audience() from public, anon, authenticated;
revoke execute on function public.rls_auto_enable() from public, anon, authenticated;

-- These RPCs rely on auth.uid(); keep them for signed-in users only.
revoke execute on function public.can_use_topic(text) from public, anon;
grant execute on function public.can_use_topic(text) to authenticated;
revoke execute on function public.edit_message(uuid, text) from public, anon;
grant execute on function public.edit_message(uuid, text) to authenticated;
revoke execute on function public.is_blocked(uuid) from public, anon;
grant execute on function public.is_blocked(uuid) to authenticated;
revoke execute on function public.react_message(uuid, text) from public, anon;
grant execute on function public.react_message(uuid, text) to authenticated;
revoke execute on function public.post_view_counts(uuid[]) from public, anon;
grant execute on function public.post_view_counts(uuid[]) to authenticated;

-- Pin search_path for trigger functions flagged by the linter.
alter function public.check_profile() set search_path = public, pg_temp;
alter function public.force_created_at() set search_path = public, pg_temp;
alter function public.protect_is_admin() set search_path = public, pg_temp;
