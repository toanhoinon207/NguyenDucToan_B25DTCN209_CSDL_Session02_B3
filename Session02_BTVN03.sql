-- ORDERS --
-- maDon (int), ngayDat (date), tongTien (decimal(10, 2)), maKhachHang (int)
-- Ràng buộc: primary key, auto_increment, default (current_date), not null, check, foreign key
-- CUSTOMERS --
-- maKhachHang int, fullName (varchar(50)), email (varchar(50))
-- Ràng buộc: primary key, not null, unique
create database order_management;
use order_management;

create table customers(
	maKhachHang int auto_increment primary key,
    fullName varchar(50) not null,
    email varchar(50) not null unique
);

create table orders(
	maDon int auto_increment primary key,
    ngayDat date default (current_date),
    tongTien decimal(10, 2) not null check (tongTien >=0),
    maKhachHang int not null,
	foreign key (maKhachHang) references customers(maKhachHang)
);
