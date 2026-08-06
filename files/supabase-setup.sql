-- ═══════════════════════════════════════════════════════════════
-- Ejecuta este script completo en Supabase → SQL Editor → New query
-- ═══════════════════════════════════════════════════════════════

-- Tabla donde vive cada foto del portafolio
create table if not exists public.portfolio_items (
  id uuid primary key default gen_random_uuid(),
  title text not null,          -- ej: "Obra-01"
  category text,                -- ej: "Cocina"
  area_m2 text,                 -- ej: "18 m²"
  image_url text not null,      -- URL pública de la foto (se llena sola al subir)
  position integer default 0,   -- orden en la grilla (menor = primero)
  created_at timestamptz default now()
);

-- Activa seguridad a nivel de fila
alter table public.portfolio_items enable row level security;

-- Cualquiera puede LEER el portafolio (para que el sitio público lo muestre)
create policy "Lectura publica portfolio"
  on public.portfolio_items
  for select
  using (true);

-- Solo un usuario autenticado (tú, desde admin.html) puede crear/editar/borrar
create policy "Escritura solo autenticada portfolio"
  on public.portfolio_items
  for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

-- ═══════════════════════════════════════════════════════════════
-- Storage: además de este script debes crear el bucket "portfolio"
-- manualmente en Supabase → Storage → New bucket → nombre "portfolio"
-- → marca la opción "Public bucket". Luego vuelve aquí y ejecuta esto:
-- ═══════════════════════════════════════════════════════════════

create policy "Lectura publica storage portfolio"
  on storage.objects for select
  using (bucket_id = 'portfolio');

create policy "Subida autenticada storage portfolio"
  on storage.objects for insert
  with check (bucket_id = 'portfolio' and auth.role() = 'authenticated');

create policy "Borrado autenticado storage portfolio"
  on storage.objects for delete
  using (bucket_id = 'portfolio' and auth.role() = 'authenticated');
