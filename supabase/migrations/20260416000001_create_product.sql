create table product (
  product_id    serial          primary key,
  name          text            not null unique,
  description   text,
  allergens     text,
  price         numeric         not null,
  stock_quantity integer        not null default 0,
  category      text,
  created_at    timestamptz     not null default now()
);

alter table product enable row level security;

create policy product_public_read
  on product
  for select
  to anon, authenticated
  using (true);
