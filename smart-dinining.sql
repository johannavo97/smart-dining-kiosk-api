--DROP DATABASE IF EXISTS smart_dining;
CREATE DATABASE smart_dining;

-- Connect to smart_dining before running the rest of this file.

DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS tables_items CASCADE;
DROP TABLE IF EXISTS items CASCADE;
DROP TABLE IF EXISTS tables CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS contacts CASCADE;

CREATE TABLE contacts (
    id SERIAL PRIMARY KEY,
    address TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL,
    zip_code TEXT NOT NULL
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    contact_id INTEGER,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    FOREIGN KEY (contact_id) REFERENCES contacts(id)
        ON DELETE SET NULL
);

CREATE TABLE tables (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    capacity INTEGER NOT NULL,
    checked_in TIMESTAMP,
    status TEXT NOT NULL DEFAULT 'available',
    FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE SET NULL,
    CONSTRAINT tables_status_check
        CHECK (status IN ('available', 'occupied'))
);

CREATE TABLE items (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    unit_price DECIMAL(10, 2) NOT NULL,
    status BOOLEAN DEFAULT TRUE
);

CREATE TABLE tables_items (
    id SERIAL PRIMARY KEY,
    table_id INTEGER NOT NULL,
    item_id INTEGER NOT NULL,
    order_time TIMESTAMP NOT NULL,
    quantity INTEGER NOT NULL,
    discount DECIMAL(5, 2) DEFAULT 0,
    total_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (table_id) REFERENCES tables(id)
        ON DELETE CASCADE,
    FOREIGN KEY (item_id) REFERENCES items(id)
        ON DELETE CASCADE
);

CREATE TABLE payments (
    id SERIAL PRIMARY KEY,
    table_id INTEGER NOT NULL UNIQUE,
    payment_method TEXT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    checked_out TIMESTAMP NOT NULL,
    FOREIGN KEY (table_id) REFERENCES tables(id)
        ON DELETE CASCADE
);

INSERT INTO contacts (address, city, state, zip_code) VALUES
('111 River St', 'Seattle', 'WA', '98101'),
('222 Lake St', 'Bellevue', 'WA', '98004'),
('333 Hill St', 'Redmond', 'WA', '98052'),
('444 Valley St', 'Kirkland', 'WA', '98033'),
('555 Sunset Blvd', 'Tacoma', 'WA', '98402'),
('666 Sunrise Ave', 'Everett', 'WA', '98201'),
('777 Ocean Dr', 'Olympia', 'WA', '98501'),
('888 Forest Ln', 'Spokane', 'WA', '99201'),
('999 Desert Rd', 'Yakima', 'WA', '98901'),
('101 Mountain Rd', 'Bellingham', 'WA', '98225');

INSERT INTO users (contact_id, name, email, password) VALUES
(1, 'John Doe', 'john.doe@example.com', 'password1'),
(2, 'Jane Smith', 'jane.smith@example.com', 'password2'),
(3, 'Alice Johnson', 'alice.johnson@example.com', 'password3'),
(4, 'Bob Brown', 'bob.brown@example.com', 'password4'),
(5, 'Charlie Davis', 'charlie.davis@example.com', 'password5'),
(6, 'Emily Wilson', 'emily.wilson@example.com', 'password6'),
(7, 'Michael Scott', 'michael.scott@example.com', 'password7');

INSERT INTO tables (user_id, capacity, checked_in, status) VALUES
(1, 2,  '2024-06-01 12:00:00', 'occupied'),
(2, 4,  '2024-06-01 12:15:00', 'occupied'),
(3, 6,  '2024-06-01 18:00:00', 'occupied'),
(4, 4,  '2024-06-02 12:30:00', 'occupied'),
(5, 8,  '2024-06-02 19:00:00', 'occupied'),
(6, 2,  '2024-06-03 08:30:00', 'occupied'),
(7, 10, '2024-06-03 18:45:00', 'occupied'),
(1, 4,  '2024-06-04 12:10:00', 'occupied'),
(2, 6,  '2024-06-04 18:20:00', 'occupied'),
(3, 8,  '2024-06-05 19:10:00', 'occupied'),
(4, 2,  '2024-06-05 08:15:00', 'occupied'),
(5, 6,  '2024-06-06 12:40:00', 'occupied'),
(6, 8,  '2024-06-06 19:20:00', 'occupied'),
(7, 10, '2024-06-07 20:00:00', 'occupied'),
(1, 2,  '2024-06-08 09:00:00', 'available'),
(2, 4,  '2024-06-08 12:00:00', 'available'),
(3, 6,  '2024-06-08 18:00:00', 'available'),
(4, 8,  '2024-06-09 13:00:00', 'available'),
(5, 10, '2024-06-09 19:00:00', 'available'),
(6, 2,  '2024-06-10 08:00:00', 'available');

INSERT INTO items (name, description, unit_price, status) VALUES
('Classic Burger', 'Beef burger with lettuce, tomato, and cheese', 8.99, TRUE),
('Bacon Burger', 'Beef burger with bacon and cheddar', 10.49, TRUE),
('Chicken Burger', 'Grilled chicken burger', 9.49, TRUE),
('Pepperoni Pizza', '12-inch pepperoni pizza', 12.99, TRUE),
('Margherita Pizza', 'Tomato, mozzarella, basil pizza', 11.49, TRUE),
('BBQ Chicken Pizza', 'Chicken pizza with BBQ sauce', 13.99, TRUE),
('Alfredo Pasta', 'Creamy alfredo pasta', 10.99, TRUE),
('Spaghetti Bolognese', 'Spaghetti with meat sauce', 11.99, TRUE),
('Caesar Salad', 'Romaine, parmesan, croutons', 7.99, TRUE),
('Garden Salad', 'Mixed greens and vegetables', 6.99, TRUE),
('Sirloin Steak', '8oz grilled sirloin steak', 18.99, TRUE),
('Ribeye Steak', '10oz ribeye steak', 24.99, TRUE),
('Coke', 'Soft drink', 2.49, TRUE),
('Orange Juice', 'Fresh orange juice', 3.49, TRUE),
('Coffee', 'Hot brewed coffee', 2.99, TRUE),
('Tea', 'Hot tea', 2.49, TRUE),
('Vanilla Ice Cream', 'Two scoops vanilla ice cream', 4.99, TRUE),
('Chocolate Cake', 'Slice of chocolate cake', 5.99, TRUE),
('French Fries', 'Crispy fries', 3.99, TRUE),
('Onion Rings', 'Golden fried onion rings', 4.49, TRUE),
('Pancake Stack', 'Three fluffy pancakes', 7.49, TRUE),
('Omelette', 'Cheese and veggie omelette', 8.49, TRUE),
('Fish and Chips', 'Fried fish with fries', 13.49, TRUE),
('Grilled Salmon', 'Salmon fillet with herbs', 17.99, TRUE),
('Milkshake', 'Vanilla milkshake', 4.99, TRUE),
('Cheesecake', 'Slice of cheesecake', 5.49, TRUE),
('Mushroom Soup', 'Creamy mushroom soup', 6.49, TRUE),
('Garlic Bread', 'Toasted garlic bread', 4.25, TRUE),
('Tacos', 'Three beef tacos', 9.99, TRUE),
('Nachos', 'Loaded nachos with cheese', 8.99, TRUE);

INSERT INTO tables_items (table_id, item_id, order_time, quantity, discount, total_price) VALUES
(1, 1,  '2024-06-01 12:20:00', 2, 0.00, 17.98),
(1, 13, '2024-06-01 12:22:00', 2, 0.00, 4.98),

(2, 4,  '2024-06-01 12:35:00', 1, 0.00, 12.99),
(2, 19, '2024-06-01 12:36:00', 1, 0.00, 3.99),
(2, 15, '2024-06-01 12:38:00', 2, 0.00, 5.98),

(3, 11, '2024-06-01 18:15:00', 2, 2.00, 35.98),
(3, 14, '2024-06-01 18:18:00', 2, 0.00, 6.98),

(4, 7,  '2024-06-02 12:45:00', 1, 0.00, 10.99),
(4, 20, '2024-06-02 12:46:00', 1, 0.00, 4.49),

(5, 12, '2024-06-02 19:15:00', 2, 3.00, 46.98),
(5, 18, '2024-06-02 19:18:00', 2, 0.00, 11.98),

(6, 21, '2024-06-03 08:40:00', 1, 0.00, 7.49),
(6, 22, '2024-06-03 08:42:00', 1, 0.00, 8.49),
(6, 15, '2024-06-03 08:43:00', 1, 0.00, 2.99),

(7, 23, '2024-06-03 19:00:00', 2, 1.00, 25.98),
(7, 25, '2024-06-03 19:02:00', 2, 0.00, 9.98),

(8, 2,  '2024-06-04 12:25:00', 1, 0.00, 10.49),
(8, 19, '2024-06-04 12:27:00', 1, 0.00, 3.99),

(9, 6,  '2024-06-04 18:30:00', 1, 0.00, 13.99),
(9, 17, '2024-06-04 18:31:00', 2, 0.50, 9.48),

(10, 24, '2024-06-05 19:20:00', 1, 0.00, 17.99),
(10, 16, '2024-06-05 19:21:00', 2, 0.00, 4.98),

(11, 27, '2024-06-05 08:25:00', 1, 0.00, 6.49),
(11, 28, '2024-06-05 08:26:00', 1, 0.00, 4.25),

(12, 29, '2024-06-06 12:50:00', 2, 1.00, 18.98),
(12, 13, '2024-06-06 12:52:00', 2, 0.00, 4.98),

(13, 5,  '2024-06-06 19:30:00', 1, 0.00, 11.49),
(13, 30, '2024-06-06 19:32:00', 1, 0.00, 8.99),

(14, 8,  '2024-06-07 20:10:00', 2, 1.00, 22.98),
(14, 26, '2024-06-07 20:12:00', 2, 0.00, 10.98);

INSERT INTO payments (table_id, payment_method, amount, checked_out) VALUES
(1,  'Card',          22.96, '2024-06-01 13:15:00'),
(2,  'Cash',          22.96, '2024-06-01 13:30:00'),
(3,  'Mobile Wallet', 42.96, '2024-06-01 19:30:00'),
(4,  'Card',          15.48, '2024-06-02 13:40:00'),
(5,  'Cash',          58.96, '2024-06-02 20:30:00'),
(6,  'Card',          18.97, '2024-06-03 09:30:00'),
(7,  'Mobile Wallet', 35.96, '2024-06-03 20:15:00'),
(8,  'Cash',          14.48, '2024-06-04 13:10:00'),
(9,  'Card',          23.47, '2024-06-04 19:20:00'),
(10, 'Mobile Wallet', 22.97, '2024-06-05 20:10:00'),
(11, 'Cash',          10.74, '2024-06-05 09:00:00'),
(12, 'Card',          23.96, '2024-06-06 13:45:00'),
(13, 'Cash',          20.48, '2024-06-06 20:20:00'),
(14, 'Mobile Wallet', 33.96, '2024-06-07 21:30:00');