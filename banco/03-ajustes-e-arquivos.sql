begin;
alter table public.ordens_servico alter column agendamento_id type text using agendamento_id::text;
insert into storage.buckets(id,name,public) values ('vistorias-pdf','vistorias-pdf',true),('vistorias-fotos','vistorias-fotos',true) on conflict (id) do update set public=true;
create policy equipe_envia on storage.objects for insert to authenticated with check (bucket_id in ('vistorias-pdf','vistorias-fotos') and (select privado.perfil()) is not null);
create policy equipe_ve on storage.objects for select to authenticated using (bucket_id in ('vistorias-pdf','vistorias-fotos') and (select privado.perfil()) is not null);
create policy equipe_atualiza on storage.objects for update to authenticated using (bucket_id in ('vistorias-pdf','vistorias-fotos') and (select privado.perfil()) is not null) with check (bucket_id in ('vistorias-pdf','vistorias-fotos') and (select privado.perfil()) is not null);
commit;