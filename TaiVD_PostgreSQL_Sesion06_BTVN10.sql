CREATE DATABASE session06;

CREATE SCHEMA btvn10;

set search_path to btvn10;

CREATE TABLE OldCustomers
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE NewCustomers
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(50)
);

INSERT INTO OldCustomers (name, city)
VALUES ('Nguyễn Văn A', 'Hà Nội'),
       ('Trần Thị B', 'Đà Nẵng'),
       ('Lê Văn C', 'Hồ Chí Minh'),
       ('Phạm Thị D', 'Hà Nội');

INSERT INTO NewCustomers (name, city)
VALUES ('Lê Văn C', 'Hồ Chí Minh'),
       ('Phạm Thị D', 'Hà Nội'),
       ('Vũ Văn E', 'Hải Phòng'),
       ('Đỗ Thị F', 'Hà Nội');

--1. Lấy danh sách tất cả khách hàng (cũ + mới) không trùng lặp (UNION)
SELECT name, city
FROM NewCustomers
UNION
SELECT name, city
FROM OldCustomers;

--2. Tìm khách hàng vừa thuộc bảng OldCustomers vừa thuộc bảng NewCustomers (INTERSECT)
SELECT name, city
FROM NewCustomers
INTERSECT
SELECT name, city
FROM OldCustomers;

--3. Tính số lượng khách hàng ở từng thành phố (dùng GROUP BY city)
SELECT city, COUNT(*) AS customer_count
FROM (SELECT name, city
      FROM OldCustomers
      UNION
      SELECT name, city
      FROM NewCustomers) AS AllCustomers
GROUP BY city;

--4. Tìm thành phố có nhiều khách hàng nhất (dùng Subquery và MAX)
SELECT city,
       COUNT(*) AS customer_count
FROM (SELECT name, city
      FROM OldCustomers
      UNION
      SELECT name, city
      FROM NewCustomers) AS AllCustomers
GROUP BY city
HAVING COUNT(*) = (SELECT MAX(city_count)
                   FROM (SELECT COUNT(*) AS city_count
                         FROM (SELECT name, city
                               FROM OldCustomers
                               UNION
                               SELECT name, city
                               FROM NewCustomers) AS CombinedList
                         GROUP BY city) AS MaxCountSubquery);