-- Ejecutar en Supabase > SQL Editor (NO borra datos): agrega la moneda a cada movimiento
alter table public.expenses
  add column if not exists currency text not null default 'ARS' check (char_length(currency) = 3);
