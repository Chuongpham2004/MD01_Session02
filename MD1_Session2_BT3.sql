create table sales.Customers(
    customer_id serial primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) not null unique,
    phone varchar(20)
);
create table sales.Products(
    product_id serial primary key,
    product_name varchar(100) not null,
    price numeric(10,2) not null,
    stock_quantity integer not null check (stock_quantity >= 0)
);
create table sales.Orders(
    order_id serial primary key,
    customer_id int references sales.Customers(customer_id),
    order_date date not null
);
create table sales.OrderItems(
    order_item_id serial primary key,
    order_id int references sales.Orders(order_id),
    product_id int references sales.Products(product_id),
    quantity integer not null check (quantity > 0)
);