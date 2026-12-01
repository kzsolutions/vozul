drop policy if exists "admin_atualiza_denuncias" on public.denuncias;
create policy "admin_atualiza_denuncias" on public.denuncias
  for update to authenticated
  using (
    (select public.is_admin()) and (
      (select public.is_super_admin())
      or (
        faculdade = (select public.current_user_faculdade())
        and (
          (select public.current_user_polo()) is null
          or polo_id = (select public.current_user_polo())
        )
      )
    )
  )
  with check (
    (select public.is_admin()) and (
      (select public.is_super_admin())
      or (
        faculdade = (select public.current_user_faculdade())
        and (
          (select public.current_user_polo()) is null
          or polo_id = (select public.current_user_polo())
        )
      )
    )
  );
