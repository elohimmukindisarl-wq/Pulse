-- Enforce private-profile visibility at the database layer.
-- Existing permissive SELECT policies remain in place, but these restrictive
-- policies ensure that they cannot expose private profiles or their posts.

drop policy if exists "profiles_visibility_guard" on public.profiles;
create policy "profiles_visibility_guard"
on public.profiles
as restrictive
for select
to public
using (
  id = (select auth.uid())
  or coalesce(is_private, false) = false
  or exists (
    select 1
    from public.follows f
    where f.follower_id = (select auth.uid())
      and f.following_id = profiles.id
  )
);

drop policy if exists "posts_audience" on public.posts;
create policy "posts_audience"
on public.posts
as restrictive
for select
to public
using (
  user_id = (select auth.uid())
  or exists (
    select 1
    from public.follows f
    where f.follower_id = (select auth.uid())
      and f.following_id = posts.user_id
  )
  or (
    audience = 'public'
    and exists (
      select 1
      from public.profiles p
      where p.id = posts.user_id
        and coalesce(p.is_private, false) = false
    )
  )
);
