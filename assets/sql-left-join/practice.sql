CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT NOT NULL);
CREATE TABLE orders (id INTEGER PRIMARY KEY, customer_id INTEGER NOT NULL REFERENCES customers(id));
INSERT INTO customers VALUES (1,'Анна'),(2,'Иван'),(3,'Ольга');
INSERT INTO orders VALUES (101,1),(102,1),(103,3);
SELECT c.id,c.name,o.id AS order_id FROM customers c LEFT JOIN orders o ON c.id=o.customer_id ORDER BY c.id,o.id;
SELECT c.id,c.name FROM customers c LEFT JOIN orders o ON c.id=o.customer_id WHERE o.id IS NULL;
