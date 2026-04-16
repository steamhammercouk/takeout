create table basket (
  customer_id   uuid            not null references customer(customer_id) on delete cascade,
  product_id    integer         not null references product(product_id) on delete cascade,
  quantity      integer         not null default 1,
  primary key (customer_id, product_id)
);

alter table basket enable row level security;

create policy basket_select
  on basket
  for select
  to authenticated
  using (customer_id = auth.uid());

create policy basket_insert
  on basket
  for insert
  to authenticated
  with check (customer_id = auth.uid());

create policy basket_update
  on basket
  for update
  to authenticated
  using (customer_id = auth.uid());

create policy basket_delete
  on basket
  for delete
  to authenticated
  using (customer_id = auth.uid());
