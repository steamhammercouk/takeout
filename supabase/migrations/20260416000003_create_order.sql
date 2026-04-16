create table "order" (
  order_id      bigint          generated always as identity primary key,
  customer_id   uuid            not null references customer(customer_id) on delete restrict,
  order_date    timestamptz     not null default now(),
  status        text            not null default 'pending',
  total_amount  numeric         not null default 0
);

alter table "order" enable row level security;

create policy order_select
  on "order"
  for select
  to authenticated
  using (customer_id = auth.uid());

create policy order_insert
  on "order"
  for insert
  to authenticated
  with check (customer_id = auth.uid());

create policy order_update
  on "order"
  for update
  to authenticated
  using (customer_id = auth.uid());
