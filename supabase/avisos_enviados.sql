-- Registro de los avisos por evento que ya se enviaron. Sirve para que el aviso de
-- facturación, cuando se reenvía, incluya solo los documentos subidos desde el último.
-- Se puede correr más de una vez.

create table if not exists avisos_enviados (
  id uuid primary key default gen_random_uuid(),
  operacion_id uuid not null references operaciones(id) on delete cascade,
  evento text not null,
  enviado_at timestamptz not null default now()
);

create index if not exists avisos_enviados_operacion_idx on avisos_enviados (operacion_id, evento, enviado_at desc);

alter table avisos_enviados enable row level security;

drop policy if exists "avisos_enviados_admin_all" on avisos_enviados;
create policy "avisos_enviados_admin_all" on avisos_enviados for all using (auth_role() = 'admin');
