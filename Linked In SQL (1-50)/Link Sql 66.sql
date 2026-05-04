CREATE TABLE customer_interactions (customer_id BIGINT, interaction_date DATETIME, interaction_id BIGINT, interaction_type VARCHAR(50));

INSERT INTO customer_interactions (customer_id, interaction_date, interaction_id, interaction_type) VALUES (1, '2023-01-15 10:30:00', 101, 'Click'), (1, '2023-01-16 11:00:00', 102, 'Purchase'), (2, '2023-01-17 14:45:00', 103, 'View'), (3, '2023-01-18 09:20:00', 104, 'Share'), (3, '2023-01-18 09:25:00', 105, 'Like'), (4, '2023-01-19 12:10:00', 106, 'Comment');

CREATE TABLE user_contents (content_id BIGINT, content_text VARCHAR(255), content_type VARCHAR(50), customer_id BIGINT);

INSERT INTO user_contents (content_id, content_text, content_type, customer_id) VALUES (201, 'Welcome Post', 'Blog', 1), (202, 'Product Review', 'Review', 2), (203, 'Event Photos', 'Photo', 3), (204, 'Tutorial Video', 'Video', 3), (205, 'Survey Response', 'Survey', 4);

select customer_id,
count(distinct interaction_id) as total_interactions,
count(distinct content_id) as total_content_created
from(select ci.customer_id, ci.interaction_id,
uc.content_id from customer_interactions ci
left join user_contents uc on ci.customer_id = uc.customer_id
union
select uc.customer_id,ci.interaction_id,uc.content_id
from customer_interactions ci right join user_contents uc
on ci.customer_id = uc.customer_id) t
group by customer_id;