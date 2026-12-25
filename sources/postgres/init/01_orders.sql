CREATE TABLE orders (
  order_id INT PRIMARY KEY, customer_id INT, order_ts TIMESTAMP DEFAULT now(),
  order_total_usd NUMERIC(8,2), item VARCHAR(50));
ALTER TABLE orders REPLICA IDENTITY FULL;
INSERT INTO orders VALUES (1,1,now(),19.99,'Keyboard'),(2,2,now(),49.50,'Mouse');
