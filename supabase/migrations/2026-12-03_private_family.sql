-- Private family site: only logged-in family (the shared family login) and admins can read people.
-- Applied when the login screen went live.
drop policy if exists "people public read" on public.people;
drop policy if exists "people members read" on public.people;
create policy "people members read" on public.people for select to authenticated
  using (public.is_member() and (visible or public.is_admin()));
