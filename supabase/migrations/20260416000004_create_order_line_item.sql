create table order_line_item (
  line_item_id  bigint          generated always as identity primary key,
  order_id      bigint          not null references "order"(order_id) on delete cascade,
  product_id    integer         not null references product(product_id) on delete restrict,
  quantity      integer         not null,
  unit_price    numeric         not null,
  subtotal      numeric         not null
);

alter table order_line_item enable row level security;

create policy order_line_item_select
  on order_line_item
  for select
  to authenticated
  using (
    (select customer_id from "order" where order_id = order_line_item.order_id) = auth.uid()
  );

create policy order_line_item_insert
  on order_line_item
  for insert
  to authenticated
  with check (
    (select customer_id from "order" where order_id = order_line_item.order_id) = auth.uid()
  );

create policy order_line_item_update
  on order_line_item
  for update
  to authenticated
  using (
    (select customer_id from "order" where order_id = order_line_item.order_id) = auth.uid()
  );
