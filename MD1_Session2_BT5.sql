create table hotel.RoomTypes(
    room_type_id serial primary key,
    type_name varchar(50) not null unique,
    price_per_night numeric(10,2) check (price_per_night > 0),
    max_capacity integer check (max_capacity > 0)
);
create table hotel.Rooms(
    room_id serial primary key,
    room_number varchar(10) not null unique,
    room_type_id int references hotel.RoomTypes(room_type_id) on delete cascade,
    status varchar(20) check(status in ('available', 'occupied','maintenance'))
);
create table hotel.Customers(
    customer_id serial primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null
);
create table hotel.Bookings(
    booking_id serial primary key,
    customer_id int references hotel.Customers(customer_id) on delete cascade,
    room_id int references hotel.Rooms(room_id) on delete cascade,
    check_in_date date,
    check_out_date date,
    status varchar(20) check(status in ('pending', 'confirmed','cancelled')),
    total_price numeric(10,2) check (total_price > 0)
);
create table hotel.Payments(
    payment_id serial primary key,
    booking_id int references hotel.Bookings(booking_id) on delete cascade unique,
    amount numeric(10,2) check (amount > 0),
    payment_date date not null default current_date,
    payment_method varchar(20) check(payment_method in ('cash', 'credit card','debit card'))
);
