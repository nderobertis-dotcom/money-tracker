-- Carburante: prezzo al litro e chilometri del contachilometri al rifornimento.
-- Da eseguire una volta nel SQL Editor del progetto Supabase del money tracker.
alter table public.transactions
  add column if not exists fuel_price numeric(6,3) check (fuel_price is null or fuel_price > 0),
  add column if not exists odometer_km integer check (odometer_km is null or odometer_km >= 0);
