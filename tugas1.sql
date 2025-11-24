MariaDB [(none)]> show databases
    -> ;
+--------------------+
| Database           |
+--------------------+
| belajar            |
| d0224502           |
| fahmianshar        |
| fahmislank         |
| information_schema |
| mysql              |
| performance_schema |
| perpus             |
| pertemuan3         |
| phpmyadmin         |
| test               |
| tugas1_d0224502    |
| tugas3_d0224502    |
| uts_d0224502       |
+--------------------+
14 rows in set (0.100 sec)

MariaDB [(none)]> CREATE DATABASE sales_db;
Query OK, 1 row affected (0.002 sec)

MariaDB [(none)]> USE sales_db;
Database changed
MariaDB [sales_db]> CREATE TABLE customers (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     name VARCHAR(100) NOT NULL,
    ->     city VARCHAR(100),
    ->     phone VARCHAR(20)
    -> );
Query OK, 0 rows affected (0.013 sec)

MariaDB [sales_db]> CREATE TABLE products (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     product_name VARCHAR(100) NOT NULL,
    ->     price INT NOT NULL,
    ->     stock INT NOT NULL
    -> );
Query OK, 0 rows affected (0.018 sec)

MariaDB [sales_db]> CREATE TABLE orders (
    ->     id INT AUTO_INCREMENT PRIMARY KEY,
    ->     customer_id INT,
    ->     product_id INT,
    ->     quantity INT NOT NULL,
    ->     order_date DATE,
    ->     FOREIGN KEY (customer_id) REFERENCES customers(id),
    ->     FOREIGN KEY (product_id) REFERENCES products(id)
    -> );
Query OK, 0 rows affected (0.046 sec)

MariaDB [sales_db]> INSERT INTO customers (name, city, phone) VALUES
    -> ('Andi', 'Jakarta', '081200001'),
    -> ('Budi', 'Bandung', '081200002'),
    -> ('Siti', 'Surabaya', '081200003'),
    -> ('Rudi', 'Semarang', '081200004'),
    -> ('Dewi', 'Medan', '081200005'),
    -> ('Fajar', 'Makassar', '081200006'),
    -> ('Wawan', 'Palembang', '081200007'),
    -> ('Nina', 'Bogor', '081200008'),
    -> ('Citra', 'Depok', '081200009'),
    -> ('Rama', 'Malang', '081200010'),
    -> ('Dian', 'Bali', '081200011'),
    -> ('Tommy', 'Batam', '081200012'),
    -> ('Lina', 'Padang', '081200013'),
    -> ('Rina', 'Pontianak', '081200014'),
    -> ('Hadi', 'Pekanbaru', '081200015');
Query OK, 15 rows affected (0.066 sec)
Records: 15  Duplicates: 0  Warnings: 0

MariaDB [sales_db]> INSERT INTO products (product_name, price, stock) VALUES
    -> ('Keyboard', 150000, 50),
    -> ('Mouse', 90000, 80),
    -> ('Monitor 24 inch', 1500000, 20),
    -> ('Flashdisk 32GB', 60000, 100),
    -> ('Laptop i5', 7500000, 10),
    -> ('Laptop i7', 11500000, 7),
    -> ('Headset Gaming', 250000, 30),
    -> ('Webcam', 300000, 25),
    -> ('Charger Laptop', 200000, 40),
    -> ('Speaker USB', 120000, 35),
    -> ('Harddisk 1TB', 800000, 15),
    -> ('SSD 512GB', 950000, 18),
    -> ('Mousepad', 30000, 70),
    -> ('Kabel HDMI', 45000, 60),
    -> ('Printer', 1200000, 12);
Query OK, 15 rows affected (0.007 sec)
Records: 15  Duplicates: 0  Warnings: 0

MariaDB [sales_db]> INSERT INTO orders (customer_id, product_id, quantity, order_date) VALUES
    -> (1, 3, 1, '2024-01-02'),
    -> (2, 1, 2, '2024-01-05'),
    -> (3, 5, 1, '2024-01-06'),
    -> (4, 2, 3, '2024-01-07'),
    -> (5, 4, 4, '2024-01-08'),
    -> (6, 7, 1, '2024-01-09'),
    -> (7, 6, 1, '2024-01-10'),
    -> (8, 8, 1, '2024-01-11'),
    -> (9, 9, 2, '2024-01-11'),
    -> (10, 10, 1, '2024-01-12'),
    -> (11, 11, 1, '2024-01-13'),
    -> (12, 12, 1, '2024-01-14'),
    -> (13, 13, 5, '2024-01-15'),
    -> (14, 14, 3, '2024-01-16'),
    -> (15, 15, 1, '2024-01-17');
Query OK, 15 rows affected (0.009 sec)
Records: 15  Duplicates: 0  Warnings: 0
