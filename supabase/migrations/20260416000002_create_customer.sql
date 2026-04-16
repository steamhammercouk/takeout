create table customer (
  customer_id   uuid            primary key references auth.users(id) on delete cascade,
  email         text            not null unique,
  first_name    text,
  last_name     text,
  address_1     text,
  address_2     text,
  city          text,
  postcode      text,
  phone         text
);

alter table customer enable row level security;

create policy customer_select
  on customer
  for select
  to authenticated
  using (customer_id = auth.uid());

create policy customer_insert
  on customer
  for insert
  to authenticated
  with check (customer_id = auth.uid());

create policy customer_update
  on customer
  for update
  to authenticated
  using (customer_id = auth.uid());
