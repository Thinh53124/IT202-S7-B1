/*
cần thay dấu = bằng in nếu như muốn hiển thị nhiều dòng
khi dùng toán tử = với subquery thì nó đang so sánh một giá trị đơn lẻ 
*/
drop database if exists b1s7;
create database b1s7;
use b1s7;

create table instructors(
id int primary key auto_increment,
name varchar(50) not null
);

create table courses(
id int primary key auto_increment,
title varchar(50) not null,
price decimal(4,2) not null,
instructor_id int,
foreign key(instructor_id) references instructors (id)
);

INSERT INTO instructors (name) VALUES 
('Giảng viên B'), 
('Giảng viên C'), 
('Giảng viên D'), 
('Giảng viên E'),
('Trần Văn A');

INSERT INTO courses (title, price, instructor_id) VALUES
('HTML Cơ bản', 25.50, 1),
('CSS Nâng cao', 40.00, 2),
('JavaScript Đỉnh cao', 50.00, 5), 
('Reactjs Thực chiến', 25.50, 5), 
('Database MySQL', 30.00, 3),
('NodeJS Backend', 40.00, 4),
('Python Machine Learning', 25.50, 1),
('C++ Lập trình', 99.00, 2),
('Thiết kế UI/UX', 40.00, 5),
('System Design', 55.00, 3);

select title, price
from courses
where price in (select price from courses where instructor_id = 5);