CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    status VARCHAR(20)
);

-- Insert sample data
INSERT INTO customers VALUES
(1, 'Alice Johnson', 'alice@email.com', 'New York', '2024-01-15'),
(2, 'Bob Smith', 'bob@email.com', 'Los Angeles', '2024-02-20'),
(3, 'Carol White', 'carol@email.com', 'Chicago', '2024-03-10'),
(4, 'David Brown', 'david@email.com', 'New York', '2024-01-25'),
(5, 'Emma Davis', 'emma@email.com', 'Boston', '2024-04-05');

INSERT INTO orders VALUES
(101, 1, '2024-05-01', 150.00, 'Completed'),
(102, 1, '2024-06-15', 200.00, 'Completed'),
(103, 2, '2024-05-20', 75.00, 'Pending'),
(104, 3, '2024-06-01', 300.00, 'Completed'),
(105, 4, '2024-06-10', 125.00, 'Cancelled'),
(106, 2, '2024-07-01', 450.00, 'Completed'),
(107, 5, '2024-07-15', 89.99, 'Pending');

-- TASK 1: Find customers from New York or Los Angeles
SELECT name, city
FROM customers
WHERE city = 'New York' OR city = 'Los Angeles';


