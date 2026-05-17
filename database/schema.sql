create extension if not exists "pgcrypto";

create table products (
    id uuid primary key default gen_random_uuid(),
    name varchar(255) not null,
    description text,
    sku varchar(255) unique not null,
    category varchar(255),
    created_at timestamp default now(),
    updated_at timestamp default now()
);

create table stock_items (
    id uuid primary key default gen_random_uuid(),
    product_id uuid not null references products(id) on delete cascade,
    quantity integer not null,
    unit_price decimal(10,2) not null,
    location varchar(255),
    updated_at timestamp default now()
);

create or replace view stock_summary as
select
    p.id as product_id,
    p.name as product_name,
    coalesce(sum(s.quantity), 0) as total_quantity
from products p
left join stock_items s on s.product_id = p.id
group by p.id, p.name;
