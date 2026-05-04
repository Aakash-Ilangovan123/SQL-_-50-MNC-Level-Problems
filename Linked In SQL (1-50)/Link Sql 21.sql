CREATE TABLE ms_user_dimension (user_id INT PRIMARY KEY,acc_id INT);
INSERT INTO ms_user_dimension (user_id, acc_id) VALUES (1, 101),(2, 102),(3, 103),(4, 104),(5, 105);

CREATE TABLE ms_acc_dimension (acc_id INT PRIMARY KEY,paying_customer VARCHAR(10));
INSERT INTO ms_acc_dimension (acc_id, paying_customer) VALUES (101, 'Yes'),(102, 'No'),(103, 'Yes'),(104, 'No'),(105, 'No');

CREATE TABLE ms_download_facts (date DATETIME,user_id INT,downloads INT);
INSERT INTO ms_download_facts (date, user_id, downloads) VALUES ('2024-10-01', 1, 10),('2024-10-01', 2, 15),('2024-10-02', 1, 8),('2024-10-02', 3, 12),('2024-10-02', 4, 20),('2024-10-03', 2, 25),('2024-10-03', 5, 18);



with cte as (select ud.user_id, paying_customer, date, downloads
from ms_user_dimension ud join ms_acc_dimension ad on ud.acc_id = ad.acc_id
join ms_download_facts df on ud.user_id = df.user_id)

select date, sum(case when paying_customer = 'yes' then downloads else 0 end) as paying,
sum(case when paying_customer = 'no' then downloads else 0 end) as non_paying
from cte 
group by date
having sum(case when paying_customer = 'yes' then downloads else 0 end) < 
sum(case when paying_customer = 'no' then downloads else 0 end)
order by date