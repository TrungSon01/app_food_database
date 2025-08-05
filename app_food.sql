
drop database app_food;
create database app_food;
use app_food;
-- tạo bảng trong database
create table `user` (
    user_id int auto_increment primary key,
    full_name varchar(255),
    email varchar(255),
    `password` varchar(255)
);

create table restaurant (
    res_id int auto_increment primary key,
    res_name varchar(255),
    image varchar(255),
    `desc` varchar(500)
);

create table food_type (
    type_id int auto_increment primary key,
    type_name varchar(255)
);


create table food (
    food_id int auto_increment primary key,
    food_name varchar(255),
    image varchar(255),
    price FLOAT,
    `desc` varchar(500),
    type_id INT,
    foreign key (type_id) references food_type(type_id)
);

create table sub_food (
    sub_id int auto_increment primary key,
    sub_name varchar(255),
    sub_price float,
    food_id int,
    foreign key (food_id) references food(food_id)
);


create table `order` (
    user_id int,
    food_id int,
    amount int,
    code varchar(255),
    arr_sub_id varchar(255),
    foreign key (user_id) references user(user_id),
    foreign key (food_id) references food(food_id)
);


create table rate_res (
    user_id int,
    res_id int,
    amount int,
    date_rate datetime,
    primary key (user_id, res_id),
    foreign key (user_id) references user(user_id),
    foreign key (res_id) references restaurant(res_id)
);


create table like_res (
    user_id int,
    res_id int,
    date_like datetime,
    primary key (user_id, res_id),
    foreign key (user_id) references user(user_id),
    foreign key(res_id) references restaurant(res_id)
);

--  SINH DỮ LIỆU 

-- Dữ liệu cho bảng user 
INSERT INTO user (full_name, email, password) VALUES
('Nguyễn Trung Sơn','traidatmaxmanh@gmail.com','hihihaha'),
('Nguyễn Văn A', 'a@example.com', 'pass123'),
('Trần Thị B', 'b@example.com', 'pass456'),
('Lê Văn C', 'c@example.com', 'pass789'),
('Phạm Thị D', 'd@example.com', 'dpass'),
('Đỗ Văn E', 'e@example.com', 'epass'),
('Hoàng Thị F', 'f@example.com', 'fpass'),
('Võ Văn G', 'g@example.com', 'gpass'),
('Bùi Thị H', 'h@example.com', 'hpass'),
('Đặng Văn I', 'i@example.com', 'ipass'),
('Mai Thị J', 'j@example.com', 'jpass'),
('Ngô Văn K', 'k@example.com', 'kpass'),
('Lý Thị L', 'l@example.com', 'lpass'),
('Châu Văn M', 'm@example.com', 'mpass'),
('Vũ Thị N', 'n@example.com', 'npass'),
('Trịnh Văn O', 'o@example.com', 'opass');

-- Dữ liệu cho bảng restaurant 
INSERT INTO restaurant (res_name, image, `desc`) VALUES
('BBQ King', 'bbq.jpg', 'Đồ nướng phong cách Hàn Quốc'),
('Nhà hàng Chay Sen', 'chay.jpg', 'Ẩm thực chay thanh đạm'),
('Cơm Tấm Sài Gòn', 'comtam.jpg', 'Cơm tấm ngon đúng vị');

-- Dữ liệu cho bảng food_type 
INSERT INTO food_type (type_name) VALUES
('Món chính'),
('Món phụ'),
('Tráng miệng'),
('Đồ uống');

-- Dữ liệu cho bảng food 
INSERT INTO food (food_name, image, price, `desc`, type_id) VALUES
('Cơm tấm sườn bì', 'comtam.jpg', 45000, 'Cơm tấm truyền thống với sườn và bì', 1),
('Pizza phô mai', 'pizza.jpg', 120000, 'Pizza Ý đậm vị phô mai', 1),
('Sushi cá hồi', 'sushi.jpg', 90000, 'Sushi tươi sống', 1),
('Gỏi cuốn chay', 'goicuon.jpg', 30000, 'Gỏi cuốn chay thanh đạm', 1),
('Nước cam tươi', 'cam.jpg', 20000, 'Nước cam nguyên chất', 4),
('Khoai tây chiên', 'khoaitay.jpg', 25000, 'Khoai tây chiên giòn', 2),
('Bánh flan', 'flan.jpg', 20000, 'Bánh tráng miệng mềm mịn', 3),
('Trà sữa trân châu', 'trasua.jpg', 35000, 'Trà sữa ngọt ngào', 4),
('Cà phê sữa đá', 'cafe.jpg', 18000, 'Cà phê sữa thơm ngon', 4),
('Súp rong biển', 'sup.jpg', 30000, 'Súp thanh đạm giàu dinh dưỡng', 2),
('Bánh mì chảo', 'banhmi.jpg', 40000, 'Bánh mì chảo với trứng và pate', 1),
('Rau củ luộc', 'raucu.jpg', 20000, 'Rau củ luộc chấm kho quẹt', 2),
('Chè đậu xanh', 'che.jpg', 15000, 'Chè ngọt thanh mát', 3),
('Mì xào bò', 'mixaobo.jpg', 55000, 'Mì xào bò đậm đà', 1),
('Sữa chua dâu', 'suachua.jpg', 18000, 'Sữa chua dâu mát lạnh', 3);

-- Dữ liệu cho bảng sub_food 
INSERT INTO sub_food (sub_name, sub_price, food_id) VALUES
('Thêm trứng ốp la', 8000, 1),
('Thêm sườn', 20000, 1),
('Xốt BBQ', 10000, 2),
('Topping trứng cá', 15000, 3),
('Rau sống thêm', 5000, 4),
('Đường ít', 0, 8),
('Tăng size lớn', 10000, 8),
('Thêm thạch', 5000, 8),
('Không đá', 0, 9),
('Topping dừa', 5000, 14),
('Pate thêm', 7000, 11),
('Nước mắm chấm', 2000, 1);

-- Dữ liệu cho bảng order 
INSERT INTO `order` (user_id, food_id, amount, code, arr_sub_id) VALUES
(1, 1, 2, 'OD001', '2,3'),
(1, 3, 1, 'OD001', '1'),
(1, 5, 1, 'OD001', ''),

(2, 2, 1, 'OD002', ''),
(2, 4, 2, 'OD002', '2'),
(2, 6, 1, 'OD002', ''),

(3, 7, 3, 'OD003', '1,2'),
(3, 1, 1, 'OD003', ''),
(3, 8, 2, 'OD003', ''),

(4, 3, 2, 'OD004', ''),
(4, 5, 1, 'OD004', '3'),
(4, 9, 1, 'OD004', ''),

(5, 10, 2, 'OD005', ''),
(5, 11, 1, 'OD005', ''),
(5, 12, 1, 'OD005', ''),
(11, 12, 1, 'OD011', ''),
(12, 14, 1, 'OD012', '10');

-- Dữ liệu cho bảng rate_res 
INSERT INTO rate_res (user_id, res_id, amount, date_rate) VALUES
(1, 1, 5, '2025-08-01 12:30:00'),
(2, 2, 4, '2025-08-01 13:00:00'),
(3, 3, 5, '2025-08-02 14:15:00'),
(4, 1, 3, '2025-08-02 15:45:00'),
(5, 2, 4, '2025-08-03 11:00:00'),
(6, 3, 2, '2025-08-03 12:00:00'),
(7, 1, 4, '2025-08-03 12:15:00'),
(8, 2, 5, '2025-08-04 08:30:00'),
(9, 3, 3, '2025-08-04 09:00:00'),
(10, 1, 4, '2025-08-04 09:30:00'),
(11, 2, 3, '2025-08-04 10:00:00'),
(12, 3, 5, '2025-08-04 10:30:00'),
(13, 1, 4, '2025-08-04 11:00:00'),
(14, 2, 5, '2025-08-04 11:30:00'),
(15, 3, 4, '2025-08-04 12:00:00');

-- Dữ liệu cho bảng like_res (15 lượt like)
INSERT INTO like_res (user_id, res_id, date_like) VALUES
(1, 1, '2025-08-01 10:00:00'),
(2, 1, '2025-08-01 10:10:00'),
(3, 2, '2025-08-01 10:20:00'),
(4, 2, '2025-08-01 10:30:00'),
(5, 3, '2025-08-01 10:40:00'),
(6, 3, '2025-08-01 10:50:00'),
(7, 1, '2025-08-01 11:00:00'),
(8, 2, '2025-08-01 11:10:00'),

(1, 2, '2025-08-01 10:00:00'),
(1, 3, '2025-08-01 10:10:00'),
(2, 2, '2025-08-01 10:20:00'),
(2, 3, '2025-08-01 10:30:00'),
(3, 1, '2025-08-01 10:40:00'),
(3, 3, '2025-08-01 11:00:00'),
(4, 1, '2025-08-01 11:10:00'),

(8, 3, '2025-08-01 11:20:00'),
(10, 1, '2025-08-01 11:30:00'),
(11, 2, '2025-08-01 11:40:00'),
(12, 3, '2025-08-01 11:50:00'),
(13, 1, '2025-08-01 12:00:00'),
(14, 2, '2025-08-01 12:10:00'),
(15, 3, '2025-08-01 12:20:00');

-- lệnh truy vấn sql

-- tìm 5 người đã like nhàn hàng nhiều nhất 
select `user`.user_id,`user`.full_name,COUNT(*) as count 
from like_res 
inner join `user` on like_res.user_id = `user`.user_id
group by `user`.user_id, `user`.full_name
order by count desc
limit 5;
-- Tìm 2 nhà hàng có lượt like nhiều nhất
select restaurant.res_id , restaurant.res_name , count(*) as count from restaurant 
inner join like_res on like_res.res_id = restaurant.res_id
group by restaurant.res_id
order by count desc
limit 2;

-- timd người đặt hàng nhiều nhất
SELECT 
    `user`.user_id,
    `user`.full_name,
    COUNT(*) AS total_orders
FROM `order`
JOIN user ON `order`.user_id = `user`.user_id
GROUP BY `user`.user_id, `user`.full_name
ORDER BY total_orders DESC
LIMIT 1;

-- người dùng ko hoạt động trong hệ thống
select `user`.user_id, `user`.full_name from `user`
left join `order` on `user`.user_id = `order`.user_id
left join like_res on `user`.user_id = like_res.user_id
left join rate_res on `user`.user_id = rate_res.user_id
where `order`.user_id is null 		-- ko đặt hàng
  and like_res.user_id is null      -- ko like 
  and rate_res.user_id is null;     -- ko đánh giá



