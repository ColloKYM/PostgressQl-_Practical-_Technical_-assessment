-- Users Table
CREATE TABLE users (
	user_id SERIAL PRIMARY KEY,
	username VARCHAR (50),
	email VARCHAR (100),
	full_name VARCHAR (100),
	created_at TIMESTAMP
);

-- Posts Table
CREATE TABLE posts (
	post_id SERIAL PRIMARY KEY,
	user_id INTEGER,
	content TEXT,
	created_at	TIMESTAMP,
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Comments
CREATE TABLE comments (
	comment_id SERIAL PRIMARY KEY,
	post_id INTEGER,
	user_id INTEGER,
	comment_text TEXT,
	created_at TIMESTAMP,
FOREIGN KEY (post_id) REFERENCES posts(post_id),
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- Likes
CREATE TABLE likes (
	like_id SERIAL PRIMARY KEY,
	post_id INTEGER,
	user_id INTEGER,
	created_at TIMESTAMP,
FOREIGN KEY (post_id) REFERENCES posts(post_id),
FOREIGN KEY (user_id) REFERENCES users(user_id)
);

--Insert sample data
-- 1.  Users
INSERT INTO users ( username, email, full_name, created_at) VALUES
('alice_dev',   'alice@example.com',   'Alice Wanjiku',    '2026-10-01 09:00:00'),
('brian_tech',  'brian@example.com',   'Brian Ochieng',    '2026-10-02 10:15:00'),
('alex_codes',  'alex@example.com',    'Alex Kamau',       '2026-10-03 11:30:00'),
('diana_ui',    'diana@example.com',   'Diana Mutua',      '2026-10-04 14:20:00'),
('eric_data',   'eric@example.com',    'Eric Kiprop',      '2026-10-05 16:45:00'),
('faith_new',   'faith@example.com',   'Faith Njeri',      '2026-10-06 08:10:00');

-- 2.  Posts
INSERT INTO posts ( user_id, content, created_at) VALUES
(1, 'Just pushed my first full-stack project to GitHub!', '2026-10-10 09:30:00'), -- Alice Wanjiku
(2, 'PostgreSQL joins are starting to make so much sense today.', '2026-10-12 11:00:00'), -- Brian Ochieng
(1, 'Any tips for optimizing CSS Grid layouts on mobile screens?', '2026-10-15 14:15:00'), -- Alice Wanjiku
(3, 'Building a REST API from scratch is super rewarding.', '2026-10-18 16:40:00'), -- Alex Kamau
(4, 'Minimalist UI design always wins for user accessibility.', '2026-10-20 10:05:00'), -- Diana Mutua
(2, 'Morning coffee and debugging JavaScript promises.', '2026-10-22 08:25:00'),  --Brian Ochieng
(5, 'Data normalization saves so many headaches down the road.', '2026-10-25 13:50:00'), -- Eric Kiprop
(3, 'Weekend hackathon prep! Who else is participating?', '2026-10-28 17:10:00');  --Alex Kamau

-- 3.  Comments
INSERT INTO comments ( post_id, user_id, comment_text, created_at) VALUES
(1, 2, 'Congrats Alice! Share the repository link.', '2026-10-10 10:00:00'), -- Brian Ochieng
(1, 3, 'Awesome milestone, keep going!', '2026-10-10 10:30:00'), -- Alex Kamau
(2, 1, 'Wait until you try LEFT JOIN with aggregations!', '2026-10-12 11:45:00'), -- Alice Wanjiku
(2, 5, 'Indexes will blow your mind next.', '2026-10-12 12:15:00'),  -- Eric Kiprop
(3, 4, 'Use minmax() with auto-fit for effortless responsiveness.', '2026-10-15 15:00:00'),
(4, 1, 'Are you using Express or FastAPI?', '2026-10-18 17:00:00'),  -- Alice Wanjiku
(4, 2, 'Clean status codes make a huge difference.', '2026-10-18 17:30:00'),  -- Brian Ochieng
(5, 3, 'Totally agree, whitespace is underrated.', '2026-10-20 11:20:00'),  -- Alex Kamau
(6, 4, 'async/await makes it way cleaner to read!', '2026-10-22 09:00:00'), -- Diana Mutua
(7, 1, '3NF for the win!', '2026-10-25 14:10:00');	-- Alice Wanjiku

-- 4.   Likes
INSERT INTO likes ( post_id, user_id, created_at) VALUES
(1, 2, '2026-10-10 09:45:00'),
(1, 3, '2026-10-10 10:05:00'),
(1, 4, '2026-10-10 11:00:00'),
(1, 5, '2026-10-10 12:00:00'), -- Post 1: 4 likes
(2, 1, '2026-10-12 11:10:00'),
(2, 3, '2026-10-12 11:30:00'),
(2, 4, '2026-10-12 12:00:00'), -- Post 2: 3 likes
(4, 1, '2026-10-18 16:50:00'),
(4, 2, '2026-10-18 17:15:00'), -- Post 4: 2 likes
(5, 1, '2026-10-20 10:30:00'),
(5, 6, '2026-10-20 11:00:00'), -- Post 5: 2 likes
(3, 4, '2026-10-15 14:55:00');

-- RETRIEVE DATA
--1
SELECT * FROM users;
--2
SELECT * FROM posts;
--3
SELECT * FROM comments;
--4
SELECT * FROM posts
WHERE user_id = 1;
--5
SELECT * FROM users
WHERE username LIKE 'a%';
--6
SELECT * FROM posts
WHERE created_at > '2026-10-15 23:59:59';
--7
SELECT * FROM posts
ORDER BY created_at DESC;
--8
SELECT COUNT(*) AS total_users FROM users;
--9
SELECT COUNT(*) AS total_posts FROM posts;
--10
SELECT COUNT(*) AS total_comments FROM comments;

-- COMBINE DATA USING JSON
--1
SELECT p.post_id, u.username, p.content, p.created_at
FROM posts p 
INNER JOIN users u ON p.user_id = u.user_id; 
--2
SELECT c.comment_id, u.username, c.comment_text, c.created_at
FROM comments c
INNER JOIN users u ON c.user_id = u.user_id;
--3
SELECT c.comment_id, c.comment_text, p.post_id, p.content AS post_content
FROM comments c
INNER JOIN posts p ON c.post_id = p.post_id;
--4
SELECT p.post_id, p.content AS post_content, c.comment_id, c.comment_text
FROM posts p
LEFT JOIN comments c ON p.post_id = c.post_id
ORDER BY p.post_id;
--5
SELECT p.post_id, p.content, COUNT(l.like_id) AS total_likes
FROM posts p
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content
ORDER BY total_likes DESC;
-- 6
SELECT u.username, p.post_id, p.content, p.created_at
FROM users u
INNER JOIN posts p ON u.user_id = p.user_id
ORDER BY u.username;

-- Update and delete data
--1 
UPDATE users
SET full_name = 'Alice Wanjiku Mwangi'
WHERE user_id = 1
--2
UPDATE posts
SET content = 'Just pushed my first full-stack project to GitHub! Check it out!'
WHERE post_id = 1;
--3
DELETE FROM comments
WHERE comment_id = 10;
--4
DELETE FROM posts
WHERE post_id = 7;

--Database modification
--1
ALTER TABLE users
ADD COLUMN bio TEXT;
--2
ALTER TABLE users
ADD COLUMN profile_picture VARCHAR(255);
-- 3.
ALTER TABLE users
ALTER COLUMN username TYPE VARCHAR(100);
-- 4. 
CREATE INDEX idx_posts_user_id ON posts(user_id);

--Final
--1
SELECT u.username, COUNT(p.post_id) AS total_posts
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.username
ORDER BY total_posts DESC;
-- 2. 
SELECT p.content, u.username AS author_username, COUNT(l.like_id) AS number_of_likes
FROM posts p
INNER JOIN users u ON p.user_id = u.user_id
LEFT JOIN likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content, u.username
ORDER BY number_of_likes DESC
LIMIT 5;
-- 3.
SELECT u.user_id, u.username, u.email, u.full_name
FROM users u
LEFT JOIN posts p ON u.user_id = p.user_id
WHERE p.post_id IS NULL;
-- 4.
SELECT u.username AS commenter_username, p.content AS post_content, c.comment_text
FROM comments c
INNER JOIN posts p ON c.post_id = p.post_id
INNER JOIN users u ON c.user_id = u.user_id
ORDER BY p.post_id, c.created_at;