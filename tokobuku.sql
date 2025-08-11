-- #1 CREATE TABLE
-- Create table with constraint -> products
CREATE TABLE products (
    product_id      NUMBER(10) CONSTRAINT p_pid_pk PRIMARY KEY,
    product_name    VARCHAR2(25) NOT NULL,
    category        VARCHAR2(25) NOT NULL,
    price           NUMBER(8,2) NOT NULL
)

-- Create table with constraint -> customers
CREATE TABLE customers (
    customer_id     NUMBER(10),
    first_name      VARCHAR2(25) NOT NULL,
    last_name       VARCHAR2(25) NOT NULL,
    phone           VARCHAR2(20) NOT NULL,
    email           VARCHAR2(25) NOT NULL,
    city            VARCHAR2(20) NOT NULL,
    CONSTRAINT c_cid_pk PRIMARY KEY(customer_id),
    CONSTRAINT c_phone_email_uk UNIQUE(phone, email)
)

-- Create table with constraint -> orders
CREATE TABLE orders (
    order_id    NUMBER(10),
    order_date  DATE NOT NULL,
    customer_id NUMBER(10) NOT NULL,
    product_id  NUMBER(10) NOT NULL,
    CONSTRAINT o_oid_pk PRIMARY KEY(order_id),
    CONSTRAINT o_cid_fk FOREIGN KEY(customer_id) REFERENCES customers(customer_id),
    CONSTRAINT o_pid_fk FOREIGN KEY(product_id) REFERENCES products(product_id)
)

-- Create table with constraint -> order_details
CREATE TABLE order_details (
    order_id    NUMBER(10) NOT NULL,
    product_id  NUMBER(10) NOT NULL,
    qty         NUMBER(3) NOT NULL,
    CONSTRAINT od_oid_fk FOREIGN KEY(order_id) REFERENCES orders(order_id),
    CONSTRAINT od_pid_fk FOREIGN KEY(product_id) REFERENCES products(product_id)
)



-- #3 INSERT DATA
-- Insert -> products
INSERT INTO products (product_id, product_name, category, price)
VALUES (6001, 'Kisah Batu Menangis', 'Fiksi', 20000)

INSERT INTO products (product_id, product_name, category, price)
VALUES (6002, 'Kisah Danau Toba', 'Fiksi', 16000)

INSERT INTO products (product_id, product_name, category, price)
VALUES (6003, 'Malin Kundang', 'Fiksi', 67000)

INSERT INTO products (product_id, product_name, category, price)
VALUES (6004, 'Sirkus Pohon', 'Fiksi', 87000)

INSERT INTO products (product_id, product_name, category, price)
VALUES (14001, 'Filosofi Teras', 'Non Fiksi', 97200)

INSERT INTO products (product_id, product_name, category, price)
VALUES (14002, 'You Do You', 'Non Fiksi', 102400)

SELECT * FROM products
    
-- INSERT -> customers
INSERT INTO customers (customer_id, first_name, last_name, phone, email, city)
VALUES (1001, 'Ahmad', 'Alvian', '6281234567', 'alvianhd', 'Bekasi')

INSERT INTO customers (customer_id, first_name, last_name, phone, email, city)
VALUES (1002, 'Aulia', 'Zahra', '6282345678', 'zahraul', 'Yogyakarta')

INSERT INTO customers (customer_id, first_name, last_name, phone, email, city)
VALUES (1003, 'Krisna', 'Widya', '6283456789', 'wikrisna', 'Depok')

INSERT INTO customers (customer_id, first_name, last_name, phone, email, city)
VALUES (1004, 'Laksmono', 'Kumara', '6289876543', 'kurmono', 'Yogyakarta')

INSERT INTO customers (customer_id, first_name, last_name, phone, email, city)
VALUES (1005, 'Nabil', 'Herlangga', '6281122334', 'nabilher', 'Bogor')

INSERT INTO customers (customer_id, first_name, last_name, phone, email, city)
VALUES (1006, 'Ria', 'Lestari', '6282233445', 'lesria', 'Bogor')

SELECT * FROM customers

-- INSERT -> orders
INSERT ALL
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15001, '24 May 2018', 1004, 6001)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15002, '29 May 2018', 1004, 14001)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15003, '10 Jun 2018', 1001, 6004)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15004, '10 Jun 2018', 1003, 6003)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15005, '13 Jun 2018', 1002, 6004)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15006, '1 Jul 2018', 1004, 14001)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15007, '15 Jul 2018', 1005, 14002)
	INTO orders (order_id, order_date, customer_id, product_id) VALUES (15008, '20 Jul 2018', 1006, 6002)
SELECT * FROM dual


-- INSERT -> order_details
INSERT ALL
	INTO order_details (order_id, product_id, qty) VALUES (15001, 6001, 1)
	INTO order_details (order_id, product_id, qty) VALUES (15002, 14001, 1)
	INTO order_details (order_id, product_id, qty) VALUES (15003, 6004, 2)
	INTO order_details (order_id, product_id, qty) VALUES (15004, 6003, 2)
	INTO order_details (order_id, product_id, qty) VALUES (15005, 6004, 1)
	INTO order_details (order_id, product_id, qty) VALUES (15006, 14001, 1)
	INTO order_details (order_id, product_id, qty) VALUES (15007, 14002, 2)
	INTO order_details (order_id, product_id, qty) VALUES (15008, 6002, 4)
SELECT * FROM dual


-- # CREATE VIEW & SEQUENCE
-- Create View Fiksi for category 'Fiksi'
CREATE VIEW fiksi
AS SELECT * FROM products
WHERE category = 'Fiksi'

SELECT * FROM fiksi

SELECT * FROM fiksi
WHERE price < 50000

-- Query without view
SELECT * FROM products
WHERE category = 'Fiksi' AND price < 50000


-- Create View bogor for customer with domicile Bogor
CREATE VIEW bogor
AS SELECT customer_id, first_name, city
FROM customers
WHERE city = 'Bogor'

SELECT * FROM bogor

-- CREATE SEQUENCE
-- Check max number manual
SELECT * FROM orders

-- Check max number using group function (case: if data up to 100000 rows)
SELECT MAX(order_id) FROM orders

-- Create sequence
CREATE SEQUENCE orders_sequence3
INCREMENT BY 1
START WITH 15010
MAXVALUE 50000
NOCACHE
NOCYCLE

-- INSERT BY SEQUENCE
INSERT INTO orders (order_id, order_date, customer_id, product_id)
VALUES (orders_sequence3.NEXTVAL, '30-Oct-2018', '1004', '6003')

SELECT * FROM orders


-- # CREATE INDEX & SYNONYM

-- Create Index
-- create index for column last_name from customers table
CREATE INDEX idx_cust_lname ON customers(last_name)

SELECT * FROM customers
WHERE last_name = 'Alvian'

-- create index for column product_id & product_name from products table
CREATE INDEX idx_products_id_name ON products(product_id, product_name)

SELECT * FROM products
WHERE (product_id BETWEEN 6001 AND 14002) AND (product_name LIKE 'Kisah%')

-- CREATE SYNONYM
-- Create view for customer with domicile Yogyakarta
CREATE VIEW customer_with_domicile_yogyakarta
AS SELECT customer_id, first_name, last_name, city
FROM customers
WHERE city = 'Yogyakarta'

-- Select data from view without synonym
SELECT * 
FROM customer_with_domicile_yogyakarta

-- Create synonym for view
CREATE SYNONYM cust_jogja FOR customer_with_domicile_yogyakarta

-- Select data from view using synonym
SELECT * FROM cust_jogja



