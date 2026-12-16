CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    city        VARCHAR(50),
    signup_date DATE
);
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    category   VARCHAR(30),
    price      DECIMAL(10,2) CHECK (price > 0)
);
CREATE TABLE orders (
    order_id    INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date  DATE,
    status      VARCHAR(20)
);
CREATE TABLE order_items (
    order_id   INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity   INTEGER CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);
