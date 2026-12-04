-- Tabelas do painel comercial no projeto "bee turbo" (aplicado em 04/12/2026 como migração comercial_reativacao).
-- Usa a equipe e a função de acesso que a extensão já usa: public.bee_equipe e privado.eh_equipe().
create table if not exists public.com_empresas (
  id bigint primary key, emp text, cat text, bairro text, cidade text, rede text, status text,
  tel1 text, tel2 text, email text, cham integer not null default 0, canc real not null default 0,
  prim date, ult date, valor real not null default 0, resp text, criado date,
  cham0 integer, ult0 date, status0 text, base0 boolean not null default false,
  atualizado timestamptz not null default now());
create table if not exists public.com_crm (id bigint primary key references public.com_empresas(id), doc jsonb not null, updated_by text, updated_at timestamptz not null default now());
create table if not exists public.com_prospects (id uuid primary key default gen_random_uuid(), doc jsonb not null, updated_by text, updated_at timestamptz not null default now());
create table if not exists public.com_base_snap (ref date primary key, resumo jsonb not null, criado timestamptz not null default now());
-- RLS: select/insert/update só para (select privado.eh_equipe()); sem delete; anon sem acesso.
-- Tempo real: com_crm e com_prospects na publicação supabase_realtime.
