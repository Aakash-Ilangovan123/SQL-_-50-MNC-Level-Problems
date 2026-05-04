CREATE TABLE users(user_id INT, user_name varchar(30));
INSERT INTO users VALUES (1, 'Karl'), (2, 'Hans'), (3, 'Emma'), (4, 'Emma'), (5, 'Mike'), (6, 'Lucas'), (7, 'Sarah'), (8, 'Lucas'), (9, 'Anna'), (10, 'John');

CREATE TABLE friends(user_id INT, friend_id INT);
INSERT INTO friends VALUES (1,3),(1,5),(2,3),(2,4),(3,1),(3,2),(3,6),(4,7),(5,8),(6,9),(7,10),(8,6),(9,10),(10,7),(10,9);

with karl_friends as(
select friend_id from friends
where user_id =(select user_id from users where user_name = 'karl')
),
hans_friends as(
select friend_id from friends
where user_id =(select user_id from users where user_name = 'hans')
)
select u.user_id,u.user_name from users u
join karl_friends k on u.user_id = k.friend_id 
join hans_friends h on u.user_id = h.friend_id 
