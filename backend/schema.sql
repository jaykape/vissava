CREATE TABLE supplier (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  alias TEXT,
  origin TEXT                              
);

CREATE TABLE customer (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  alias TEXT
);

CREATE TABLE product (
  id SERIAL PRIMARY KEY,
  sku TEXT UNIQUE NOT NULL,                
  name_th TEXT NOT NULL,                   
  name_en TEXT,
  category TEXT,
  size TEXT,                               
  unit TEXT NOT NULL,                      
  package_size NUMERIC(12,3),
  package_name TEXT,
  display_order INT NOT NULL DEFAULT 0
);

CREATE TABLE product_alias (
  id SERIAL PRIMARY KEY,
  product_id INT NOT NULL REFERENCES product(id),
  alias TEXT NOT NULL
);

CREATE TABLE product_customer (
  product_id INT REFERENCES product(id),
  customer_id INT REFERENCES customer(id),
  price NUMERIC(12,2) NOT NULL,
  valid_from DATE NOT NULL,
  PRIMARY KEY (product_id, customer_id, valid_from)
);

CREATE TABLE product_supplier (
  product_id INT REFERENCES product(id),
  supplier_id INT REFERENCES supplier(id),
  price NUMERIC(12,2) NOT NULL,
  valid_from DATE NOT NULL,
  PRIMARY KEY (product_id, supplier_id, valid_from)
);

CREATE TABLE event (
  id SERIAL PRIMARY KEY,
  occurred_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  type TEXT NOT NULL CHECK (type IN ('sale', 'return', 'purchase', 'adjust')),
  product_id INT NOT NULL REFERENCES product(id),
  customer_id INT REFERENCES customer(id),
  supplier_id INT REFERENCES supplier(id),
  volume NUMERIC(12,3) NOT NULL,       
  unit_price NUMERIC(12,2),
  note TEXT,
  CHECK (
    (type IN ('sale', 'return') AND customer_id IS NOT NULL AND supplier_id IS NULL) OR
    (type = 'purchase' AND supplier_id IS NOT NULL AND customer_id IS NULL) OR
    (type = 'adjust' AND customer_id IS NULL AND supplier_id IS NULL)
  ),
  CHECK (type = 'adjust' OR volume > 0)
);

CREATE TABLE payment (
  id SERIAL PRIMARY KEY,
  paid_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  direction TEXT NOT NULL CHECK (direction IN ('in', 'out')),
  customer_id INT REFERENCES customer(id),
  supplier_id INT REFERENCES supplier(id),
  amount NUMERIC(12,2) NOT NULL CHECK (amount > 0),
  method TEXT,
  CHECK (
    (direction = 'in' AND customer_id IS NOT NULL AND supplier_id IS NULL) OR
    (direction = 'out' AND supplier_id IS NOT NULL AND customer_id IS NULL)
  )
);

CREATE VIEW product_stock AS
SELECT p.id AS product_id, p.name_th, p.name_en,
       COALESCE(SUM(CASE
         WHEN e.type IN ('purchase', 'return', 'adjust') THEN e.volume
         WHEN e.type = 'sale' THEN -e.volume
       END), 0) AS stock_remaining
FROM product p
LEFT JOIN event e ON e.product_id = p.id
GROUP BY p.id, p.name_th, p.name_en;

CREATE VIEW current_customer_price AS
SELECT DISTINCT ON (product_id, customer_id)
       product_id, customer_id, price
FROM product_customer
WHERE valid_from <= CURRENT_DATE
ORDER BY product_id, customer_id, valid_from DESC;