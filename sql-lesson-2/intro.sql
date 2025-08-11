SELECT * FROM users;

SELECT * FROM posts;

SELECT username FROM users;

SELECT * FROM posts
WHERE image = 1005;

SELECT username FROM users
WHERE username like '_%';

SELECT username FROM users
WHERE username LIKE '%\_d%' ESCAPE '\';

SELECT username FROM users
where username like 'j%'

SELECT username, created_at FROM users
WHERE created_at BETWEEN '2023-02-01'
 and '2023-02-29'

SELECT * FROM users
WHERE username LIKE 'a%'
order by username


SELECT user_id, COUNT(*) as total_comments From comments
GROUP By user_id
order BY COUNT(*)
LIMIT 10