drop table customers;
CREATE TABLE customers (id INT,first_name VARCHAR(50),last_name VARCHAR(50),city VARCHAR(100),address VARCHAR(200),phone_number VARCHAR(20));

INSERT INTO customers (id, first_name, last_name, city, address, phone_number) VALUES(1, 'Jill', 'Doe', 'New York', '123 Main St', '555-1234'),(2, 'Henry', 'Smith', 'Los Angeles', '456 Oak Ave', '555-5678'),(3, 'William', 'Johnson', 'Chicago', '789 Pine Rd', '555-8765'),(4, 'Emma', 'Daniel', 'Houston', '321 Maple Dr', '555-4321'),(5, 'Charlie', 'Davis', 'Phoenix', '654 Elm St', '555-6789');

CREATE TABLE card_orders (order_id INT,cust_id INT,order_date DATETIME,order_details VARCHAR(255),total_order_cost INT);

INSERT INTO card_orders (order_id, cust_id, order_date, order_details, total_order_cost) VALUES(1, 1, '2024-11-01 10:00:00', 'Electronics', 200),
(2, 2, '2024-11-02 11:30:00', 'Groceries', 150),
(3, 1, '2024-11-03 15:45:00', 'Clothing', 120),
(4, 3, '2024-11-04 09:10:00', 'Books', 90),
(8, 3, '2024-11-08 10:20:00', 'Groceries', 130),
(9, 1, '2024-11-09 12:00:00', 'Books', 180),
(10, 4, '2024-11-10 11:15:00', 'Electronics', 200),
(11, 5, '2024-11-11 14:45:00', 'Furniture', 150),
(12, 2, '2024-11-12 09:30:00', 'Furniture', 180);

with cte as(
select c.id as customer_id, c.first_name, c.last_name, sum(ca.total_order_cst)as total_amount from customers c
join card_orders ca on c.id = ca.cust_id
group by c.id, c.first_name, c.last_name ),
 
ranked_trans as(
select customer_id, first_name, last_name,total_amount, rank() over(order by total_amount desc) as trans_rank from cte
)
select customer_id, first_name, last_name from ranked_trans
where trans_rank =3;

---- Corrected Solution----
WITH CustomerTransactionTotals AS (
    SELECT 
        c.id AS customer_id, 
        c.first_name, 
        c.last_name,
        SUM(co.total_order_cost) AS total_transaction_amount
    FROM customers c
    JOIN card_orders co 
        ON c.id = co.cust_id
    GROUP BY c.id, c.first_name, c.last_name
),
RankedTransactions AS (
    SELECT 
        customer_id, 
        first_name, 
        last_name, 
        total_transaction_amount,
        RANK() OVER (ORDER BY total_transaction_amount DESC) AS transaction_rank
    FROM CustomerTransactionTotals
)
SELECT 
    customer_id,
    first_name,
    last_name
FROM RankedTransactions
WHERE transaction_rank = 3;