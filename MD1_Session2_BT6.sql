create table shop.Users(
    user_id serial primary key,
    username varchar(50) not null,
    email varchar(100) not null,
    password varchar(100) not null,
    role varchar(20) not null check(role in ('customer','admin'))
);
create table shop.categories(
    category_id serial primary key,
    category_name varchar(100) not null unique
);
create table shop.products(
    product_id serial primary key,
    product_name varchar(100) not null,
    price float not null check (price > 0),
    category_id int references shop.categories(category_id) on delete cascade,
    stock int check (stock >= 0)
);
create table shop.Orders(
    order_id serial primary key,
    user_id int references shop.Users(user_id) on delete cascade,
    order_date date not null,
    status varchar(20) check(status in ('Pending','Shipped','Delivered','Cancelled'))
);
create table shop.OrderDetails(
    order_detail_id serial primary key,
    order_id int references shop.Orders(order_id) on delete cascade,
    product_id int references shop.products(product_id) on delete cascade,
    quantity int check (quantity > 0),
    price_each numeric(10,2) check (price_each > 0)
);

create table shop.Payments(
    payment_id serial primary key,
    order_id int references shop.Orders(order_id) unique,
    amount numeric(10,2) check (amount > 0),
    payment_date date not null,
    payment_method varchar(20) not null check (payment_method in ('Credit Card','PayPal','Bank Transfer','Cash on Delivery','Mobile Money'))
);

