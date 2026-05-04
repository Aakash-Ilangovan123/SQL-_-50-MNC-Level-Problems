CREATE TABLE famous (user_id INT, follower_id INT);

INSERT INTO famous VALUES
(1, 2), (1, 3), (2, 4), (5, 1), (5, 3), 
(11, 7), (12, 8), (13, 5), (13, 10), 
(14, 12), (14, 3), (15, 14), (15, 13);

select * from famous;
with distinct_users as(
select user_id as users from famous
union
select follower_id as users from famous
),
follower_count as(
select user_id,count(follower_id) as followers from famous
group by user_id)

select user_id,(followers * 100.0)/ (select count(*) from distinct_users) as famou_pct
from follower_count; 	 
