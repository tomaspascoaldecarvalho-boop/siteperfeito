create table if not exists bookings (
  id bigint generated always as identity primary key,
  customer_name text not null,
  phone text not null,
  booking_date date not null,
  booking_time time not null,
  end_time time,
  service text not null,
  duration_minutes integer default 60,
  barber text default 'Principal',
  status text default 'confirmada',
  created_at timestamp with time zone default now()
);

alter table bookings enable row level security;

drop policy if exists "Allow public read bookings" on bookings;
drop policy if exists "Allow public insert bookings" on bookings;
drop policy if exists "Allow public update bookings" on bookings;

create policy "Allow public read bookings" on bookings for select to anon using (true);
create policy "Allow public insert bookings" on bookings for insert to anon with check (true);
create policy "Allow public update bookings" on bookings for update to anon using (true) with check (true);
