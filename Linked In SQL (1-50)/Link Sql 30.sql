drop table customer_state_log;
CREATE TABLE customer_state_log (cust_id VARCHAR(10),state INT,timestamp TIME);

INSERT INTO customer_state_log (cust_id, state, timestamp) 
VALUES('c001', 1, '07:00:00'),('c001', 0, '09:30:00'),
('c001', 1, '12:00:00'),('c001', 0, '14:30:00'),
('c002', 1, '08:00:00'),('c002', 0, '09:30:00'),
('c002', 1, '11:00:00'),('c002', 0, '12:30:00'),
('c002', 1, '15:00:00'),('c002', 0, '16:30:00'),
('c003', 1, '09:00:00'),('c003', 0, '10:30:00'),
('c004', 1, '10:00:00'),('c004', 0, '10:30:00'),
('c004', 1, '14:00:00'),('c004', 0, '15:30:00'),
('c005', 1, '10:00:00'),('c005', 0, '14:30:00'),
('c005', 1, '15:30:00'),('c005', 0, '18:30:00');

WITH SessionDurations AS (
    SELECT 
        cust_id,
        LAG(timestamp) OVER (PARTITION BY cust_id ORDER BY timestamp) AS session_start,
        timestamp AS session_end
    FROM customer_state_log
    WHERE state = 0
),

ActiveHours AS (
    SELECT 
        cust_id,
        TIMESTAMPDIFF(MINUTE, session_start, session_end) AS active_minutes
    FROM SessionDurations
    WHERE session_start IS NOT NULL
)

SELECT 
    cust_id,
    SUM(active_minutes) / 60 AS active_hours
FROM ActiveHours
GROUP BY cust_id;