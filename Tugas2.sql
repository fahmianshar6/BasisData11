MariaDB [sales_db]> SELECT *
    -> FROM customers
    -> WHERE city = 'Jakarta';
+----+------+---------+-----------+
| id | name | city    | phone     |
+----+------+---------+-----------+
|  1 | Andi | Jakarta | 081200001 |
+----+------+---------+-----------+
1 row in set (0.002 sec)

MariaDB [sales_db]> SELECT *
    -> FROM products
    -> WHERE price > 500000;
+----+-----------------+----------+-------+
| id | product_name    | price    | stock |
+----+-----------------+----------+-------+
|  3 | Monitor 24 inch |  1500000 |    20 |
|  5 | Laptop i5       |  7500000 |    10 |
|  6 | Laptop i7       | 11500000 |     7 |
| 11 | Harddisk 1TB    |   800000 |    15 |
| 12 | SSD 512GB       |   950000 |    18 |
| 15 | Printer         |  1200000 |    12 |
+----+-----------------+----------+-------+
6 rows in set (0.001 sec)

MariaDB [sales_db]> SELECT *
    -> FROM orders
    -> WHERE quantity > 2;
+----+-------------+------------+----------+------------+
| id | customer_id | product_id | quantity | order_date |
+----+-------------+------------+----------+------------+
|  4 |           4 |          2 |        3 | 2024-01-07 |
|  5 |           5 |          4 |        4 | 2024-01-08 |
| 13 |          13 |         13 |        5 | 2024-01-15 |
| 14 |          14 |         14 |        3 | 2024-01-16 |
+----+-------------+------------+----------+------------+
4 rows in set (0.001 sec)

MariaDB [sales_db]> SELECT *
    -> FROM products
    -> WHERE price BETWEEN 100000 AND 1000000;
+----+----------------+--------+-------+
| id | product_name   | price  | stock |
+----+----------------+--------+-------+
|  1 | Keyboard       | 150000 |    50 |
|  7 | Headset Gaming | 250000 |    30 |
|  8 | Webcam         | 300000 |    25 |
|  9 | Charger Laptop | 200000 |    40 |
| 10 | Speaker USB    | 120000 |    35 |
| 11 | Harddisk 1TB   | 800000 |    15 |
| 12 | SSD 512GB      | 950000 |    18 |
+----+----------------+--------+-------+
7 rows in set (0.001 sec)

MariaDB [sales_db]> SELECT *
    -> FROM orders
    -> WHERE order_date BETWEEN '2024-01-05' AND '2024-01-12';
+----+-------------+------------+----------+------------+
| id | customer_id | product_id | quantity | order_date |
+----+-------------+------------+----------+------------+
|  2 |           2 |          1 |        2 | 2024-01-05 |
|  3 |           3 |          5 |        1 | 2024-01-06 |
|  4 |           4 |          2 |        3 | 2024-01-07 |
|  5 |           5 |          4 |        4 | 2024-01-08 |
|  6 |           6 |          7 |        1 | 2024-01-09 |
|  7 |           7 |          6 |        1 | 2024-01-10 |
|  8 |           8 |          8 |        1 | 2024-01-11 |
|  9 |           9 |          9 |        2 | 2024-01-11 |
| 10 |          10 |         10 |        1 | 2024-01-12 |
+----+-------------+------------+----------+------------+
9 rows in set (0.001 sec)

MariaDB [sales_db]> SELECT *
    -> FROM products
    -> WHERE stock BETWEEN 20 AND 70;
+----+-----------------+---------+-------+
| id | product_name    | price   | stock |
+----+-----------------+---------+-------+
|  1 | Keyboard        |  150000 |    50 |
|  3 | Monitor 24 inch | 1500000 |    20 |
|  7 | Headset Gaming  |  250000 |    30 |
|  8 | Webcam          |  300000 |    25 |
|  9 | Charger Laptop  |  200000 |    40 |
| 10 | Speaker USB     |  120000 |    35 |
| 13 | Mousepad        |   30000 |    70 |
| 14 | Kabel HDMI      |   45000 |    60 |
+----+-----------------+---------+-------+
8 rows in set (0.001 sec)

MariaDB [sales_db]> SELECT *
    -> FROM orders
    -> WHERE order_date BETWEEN '2024-01-05' AND '2024-01-12'
    ->   AND quantity > 1;
+----+-------------+------------+----------+------------+
| id | customer_id | product_id | quantity | order_date |
+----+-------------+------------+----------+------------+
|  2 |           2 |          1 |        2 | 2024-01-05 |
|  4 |           4 |          2 |        3 | 2024-01-07 |
|  5 |           5 |          4 |        4 | 2024-01-08 |
|  9 |           9 |          9 |        2 | 2024-01-11 |
+----+-------------+------------+----------+------------+
4 rows in set (0.001 sec)

MariaDB [sales_db]> SELECT o.id, c.name AS customer, p.product_name AS product, o.order_date
    -> FROM orders o
    -> JOIN customers c ON o.customer_id = c.id
    -> JOIN products p ON o.product_id = p.id
    -> WHERE o.order_date BETWEEN '2024-01-05' AND '2024-01-12';
+----+----------+----------------+------------+
| id | customer | product        | order_date |
+----+----------+----------------+------------+
|  2 | Budi     | Keyboard       | 2024-01-05 |
|  3 | Siti     | Laptop i5      | 2024-01-06 |
|  4 | Rudi     | Mouse          | 2024-01-07 |
|  5 | Dewi     | Flashdisk 32GB | 2024-01-08 |
|  6 | Fajar    | Headset Gaming | 2024-01-09 |
|  7 | Wawan    | Laptop i7      | 2024-01-10 |
|  8 | Nina     | Webcam         | 2024-01-11 |
|  9 | Citra    | Charger Laptop | 2024-01-11 |
| 10 | Rama     | Speaker USB    | 2024-01-12 |
+----+----------+----------------+------------+
9 rows in set (0.001 sec)
