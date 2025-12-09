CREATE DATABASE IF NOT EXISTS ice_kacang_shop;
USE ice_kacang_shop;

CREATE TABLE IF NOT EXISTS USERS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role VARCHAR(20) DEFAULT 'CUSTOMER',
    address TEXT,
    phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS PRODUCTS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    base_price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(255),
    category VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS TOPPINGS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    category VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS PRODUCT_TOPPINGS (
    product_id INT,
    topping_id INT,
    PRIMARY KEY (product_id, topping_id),
    FOREIGN KEY (product_id) REFERENCES PRODUCTS(id),
    FOREIGN KEY (topping_id) REFERENCES TOPPINGS(id)
);

CREATE TABLE IF NOT EXISTS ORDERS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'Order Placed',
    payment_status VARCHAR(50) DEFAULT 'Unpaid',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT,
    FOREIGN KEY (user_id) REFERENCES USERS(id)
);

CREATE TABLE IF NOT EXISTS ORDER_ITEMS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES ORDERS(id),
    FOREIGN KEY (product_id) REFERENCES PRODUCTS(id)
);

CREATE TABLE IF NOT EXISTS ORDER_TOPPINGS (
    order_item_id INT,
    topping_id INT,
    PRIMARY KEY (order_item_id, topping_id),
    FOREIGN KEY (order_item_id) REFERENCES ORDER_ITEMS(id),
    FOREIGN KEY (topping_id) REFERENCES TOPPINGS(id)
);

CREATE TABLE IF NOT EXISTS PAYMENTS (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10, 2) NOT NULL,
    bank VARCHAR(50),
    status VARCHAR(50) DEFAULT 'Pending',
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES ORDERS(id)
);

CREATE TABLE IF NOT EXISTS ORDER_TRACKING (
    tracking_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    status VARCHAR(50),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES ORDERS(id)
);

-- Insert some sample data
INSERT INTO USERS (username, password, email, role, address, phone) VALUES 
('admin', 'admin123', 'admin@icekacang.com', 'ADMIN', 'Admin HQ', '1234567890'),
('user', 'user123', 'user@example.com', 'CUSTOMER', '123 User St', '0987654321');

INSERT INTO PRODUCTS (name, description, base_price, image_url, category) VALUES
('Classic Ice Kacang', 'Shaved ice with red beans, corn, grass jelly, and rose syrup.', 5.50, 'images/ice_kacang.jpg', 'Ice Kacang'),
('Cendol Special', 'Green rice flour jelly, coconut milk, and palm sugar syrup.', 4.50, 'images/cendol.jpg', 'Cendol'),
('Mango Shaved Ice', 'Refreshing shaved ice topped with fresh mango chunks.', 8.00, 'images/mango_ice.jpg', 'Shaved Ice');

INSERT INTO TOPPINGS (name, price, category) VALUES
('Extra Red Beans', 1.00, 'Beans'),
('Sweet Corn', 0.50, 'Corn'),
('Grass Jelly', 0.50, 'Jelly'),
('Durian Scoop', 3.00, 'Fruit'),
('Ice Cream (Vanilla)', 1.50, 'Ice Cream'),
('Attap Chee', 1.00, 'Fruit');

INSERT INTO PRODUCT_TOPPINGS (product_id, topping_id) SELECT p.id, t.id FROM PRODUCTS p, TOPPINGS t;
INSERT INTO ORDERS (user_id, total_amount, status, payment_status, shipping_address) VALUES (2, 10.00, 'Order Placed', 'Unpaid', 'Test Address');
