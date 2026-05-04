CREATE TABLE signups (signup_id INT PRIMARY KEY, signup_start_date DATETIME, signup_stop_date DATETIME, plan_id INT, location VARCHAR(100));

INSERT INTO signups (signup_id, signup_start_date, signup_stop_date, plan_id, location) VALUES 
(1, '2020-01-01 10:00:00', '2020-01-01 12:00:00', 101, 'New York'), 
(2, '2020-01-02 11:00:00', '2020-01-02 13:00:00', 102, 'Los Angeles'), 
(3, '2020-01-03 10:00:00', '2020-01-03 14:00:00', 103, 'Chicago'), 
(4, '2020-01-04 09:00:00', '2020-01-04 10:30:00', 101, 'San Francisco'), 
(5, '2020-01-05 08:00:00', '2020-01-05 11:00:00', 102, 'New York');

drop table transactions;
CREATE TABLE transactions (transaction_id INT PRIMARY KEY,signup_id INT,transaction_start_date DATETIME,amt FLOAT,FOREIGN KEY (signup_id) REFERENCES signups(signup_id));

INSERT INTO transactions (transaction_id, signup_id, transaction_start_date, amt) VALUES 
(1, 1, '2020-01-01 10:30:00', 50.00),
(2, 1, '2020-01-01 11:00:00', 30.00), 
(3, 2, '2020-01-02 11:30:00', 100.00), 
(4, 2, '2020-01-02 12:00:00', 75.00), 
(5, 3, '2020-01-03 10:30:00', 120.00), 
(6, 4, '2020-01-04 09:15:00', 80.00),
(7, 5, '2020-01-05 08:30:00', 90.00);

select * from signups;
select * from transactions;

with signup_duration as (
select s.location,avg(t.amt)as Avg_trans,
round(time_to_sec(timediff(s.signup_stop_date,s.signup_start_date))/60,0) as avg_signups from transactions t
left join signups s on t.signup_id = s.signup_id
group by s.signup_id)
select *,round((avg_trans/avg_signups),3) as ratio from signup_duration
order by ratio desc
limit 3;  --- use group by instead ---

