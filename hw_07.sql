-- Active: 1776114413783@@127.0.0.1@3306@neo
-- 1. Витяг року, місяця і числа
SELECT 
    id
,   date
,   YEAR(date) AS order_year
,   MONTH(date) AS order_month
,   DAY(date) AS order_day
FROM orders;

-- 2. Додавання одного дня
SELECT 
    id
,   date
,   DATE_ADD(date, INTERVAL 1 DAY) AS date_plus_one_day
FROM orders;

-- 3. Кількість секунд з початку відліку (timestamp)
SELECT 
    id
,   date
,   UNIX_TIMESTAMP(date) AS date_timestamp
FROM orders;

 -- 4.  Підрахунок рядків у діапазоні дат
SELECT 
    COUNT(*) AS total_orders
FROM orders
WHERE date BETWEEN '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- 5. Створення JSON-об’єкта
SELECT 
    id
,   date
,   JSON_OBJECT('id', id, 'date', date) AS json_data
FROM orders;