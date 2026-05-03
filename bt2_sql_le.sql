create database cinemagic;
use cinemagic;

create table movies (
    id int auto_increment primary key,
    title varchar(255) not null,
    duration_minutes int not null,
    age_restriction int default 0,
    check (age_restriction in (0, 13, 16, 18))
);

create table rooms (
    id int auto_increment primary key,
    name varchar(100) not null,
    max_seats int not null,
    status varchar(20) default 'active',
    check (status in ('active', 'maintenance'))
);

create table showtimes (
    id int auto_increment primary key,
    movie_id int,
    room_id int,
    show_time datetime not null,
    ticket_price decimal(10,2) not null,
    check (ticket_price >= 0),
    foreign key (movie_id) references movies(id),
    foreign key (room_id) references rooms(id)
);

create table bookings (
    id int auto_increment primary key,
    showtime_id int,
    customer_name varchar(255) not null,
    phone varchar(20),
    booking_date datetime default current_timestamp,
    foreign key (showtime_id) references showtimes(id)
);

insert into movies (title, duration_minutes, age_restriction) values
('avengers: secret wars', 150, 13),
('conan movie 27', 110, 13),
('the nun 3', 120, 18),
('kung fu panda 4', 95, 0);

insert into rooms (name, max_seats, status) values
('phong 1', 100, 'active'),
('phong 2', 80, 'active'),
('phong 3', 60, 'maintenance');

insert into showtimes (movie_id, room_id, show_time, ticket_price) values
(1, 1, '2026-05-01 09:00:00', 80000),
(2, 1, '2026-05-01 13:00:00', 75000),
(3, 2, '2026-05-01 15:00:00', 90000),
(4, 2, '2026-05-01 18:00:00', 85000),
(1, 1, '2026-05-02 20:00:00', 95000);

insert into bookings (showtime_id, customer_name, phone) values
(1, 'nguyen van a', '0900000001'),
(1, 'tran thi b', '0900000002'),
(2, 'le van c', '0900000003'),
(2, 'pham thi d', '0900000004'),
(3, 'hoang van e', '0900000005'),
(3, 'do thi f', '0900000006'),
(4, 'vu van g', '0900000007'),
(4, 'bui thi h', '0900000008'),
(5, 'dang van i', '0900000009'),
(5, 'ngo thi k', '0900000010');

update rooms
set status = 'maintenance'
where id = 1;

update showtimes
set room_id = 2
where room_id = 1;

set sql_safe_updates = 0;

delete from bookings
where phone = '0987654321';

delete from bookings
where showtime_id in (
    select id from showtimes where movie_id = 3
);

delete from showtimes
where movie_id = 3;

delete from movies
where id = 3;

select *
from movies
where duration_minutes between 90 and 120;

select *
from bookings
where showtime_id = 2
order by booking_date desc;

select *
from movies
where age_restriction = 18
or duration_minutes > 150;

select *
from showtimes
where ticket_price > 100000
and month(show_time) = month(curdate())
and year(show_time) = year(curdate());