-- Birth order among brothers and sisters (1 = eldest), used to list them in order.
alter table public.people add column if not exists birth_order smallint
  check (birth_order is null or birth_order between 1 and 99);
