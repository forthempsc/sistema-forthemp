-- Primeiro acesso: só nome e senha, só para quem o gestor liberou, por tempo limitado
begin;
alter table public.usuarios add column login text;
alter table public.usuarios add column primeiro_acesso_ate timestamptz;
create function privado.login_de(n text) returns text language sql immutable set search_path='' as $$ select trim(both '.' from regexp_replace(translate(lower(trim(n)),'áàâãäéèêëíìîïóòôõöúùûüçñ','aaaaaeeeeiiiiooooouuuucn'),'[^a-z0-9]+','.','g')) $$;
create function privado.usuario_login() returns trigger language plpgsql set search_path='' as $$
begin
new.login:=privado.login_de(new.nome);
if new.login is null or new.login='' then raise exception 'nome invalido'; end if;
if tg_op='UPDATE' and old.auth_id is not null and new.auth_id is not null and new.login<>old.login then new.login:=old.login; end if;
return new; end $$;
create trigger usuario_login before insert or update on public.usuarios for each row execute function privado.usuario_login();
create unique index usuarios_login_unico on public.usuarios(login) where ativo;
create function privado.novo_login() returns trigger language plpgsql security definer set search_path='' as $$
begin
update public.usuarios set auth_id=new.id, primeiro_acesso_ate=null where ativo and auth_id is null and primeiro_acesso_ate>now() and login||'@equipe.forthemp.com.br'=lower(new.email);
if not found then raise exception 'primeiro acesso nao liberado'; end if;
return new; end $$;
revoke all on function privado.novo_login() from public;
create trigger novo_login after insert on auth.users for each row execute function privado.novo_login();
create function public.liberar_acesso(uid uuid) returns void language plpgsql security definer set search_path='' as $$
declare a uuid;
begin
if coalesce(privado.perfil(),'') not in ('gestor','master') then raise exception 'sem permissao'; end if;
select auth_id into a from public.usuarios where id=uid and ativo;
if not found then raise exception 'usuario nao encontrado'; end if;
if a=(select auth.uid()) then raise exception 'nao pode liberar o proprio acesso'; end if;
if a is not null then delete from auth.users where id=a; end if;
update public.usuarios set auth_id=null, primeiro_acesso_ate=now()+interval '24 hours' where id=uid;
end $$;
revoke all on function public.liberar_acesso(uuid) from public, anon;
grant execute on function public.liberar_acesso(uuid) to authenticated;
insert into public.usuarios(nome,perfil,primeiro_acesso_ate) values ('Elis','gestor',now()+interval '24 hours'),('Tamara','gestor',null),('Eldecir','tecnico',null),('Bruno','tecnico',null);
commit;