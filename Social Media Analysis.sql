-- create dadabase for social media analytics
create database social_media_analytics;
use social_media_analytics;
 
--  Table usersis created
create table users(user_id int primary key,username varchar(50), join_date date, bio text);
INSERT INTO users(user_id, username, join_date, bio) VALUES
(1, 'sakshi_turkar', '2024-01-15', 'Final year student passionate about technology'),
(2, 'rahul_sharma', '2023-11-20', 'Loves coding and problem solving'),
(3, 'priya_patel', '2024-02-10', 'Data science enthusiast'),
(4, 'amit_verma', '2023-09-05', 'Backend developer and SQL expert'),
(5, 'neha_joshi', '2024-03-01', 'Interested in web development'),
(6, 'rohit_kumar', '2023-12-25', 'Aspiring software engineer'),
(7, 'ananya_singh', '2024-01-30', 'UI/UX designer and creative thinker'),
(8, 'vijay_mehta', '2023-10-18', 'Cybersecurity learner'),
(9, 'pooja_gupta', '2024-02-22', 'Machine learning beginner'),
(10, 'karan_malhotra', '2023-08-14', 'Full stack developer');
select*from users;

-- Table posts is create
create table posts(post_id int primary key,user_id INT,
    content TEXT,
    post_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO posts (post_id, user_id, content, post_date) VALUES
(1, 1, 'Excited to start my final year project!', '2024-03-05'),
(2, 2, 'Learning advanced SQL queries today.', '2024-03-06'),
(3, 3, 'Data science is really interesting!', '2024-03-07'),
(4, 4, 'Working on backend APIs.', '2024-03-08'),
(5, 5, 'Started learning React.js.', '2024-03-09'),
(6, 6, 'Practicing coding problems daily.', '2024-03-10'),
(7, 7, 'Designing a new UI prototype.', '2024-03-11'),
(8, 8, 'Exploring cybersecurity basics.', '2024-03-12'),
(9, 9, 'Trying out machine learning models.', '2024-03-13'),
(10, 10, 'Building a full stack project.', '2024-03-14');
select*from posts;

-- Table comments is create
create table comments(comment_id int primary key,
 post_id INT,
    user_id INT,
    comment_text TEXT,
    comment_date DATE,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO comments (comment_id, post_id, user_id, comment_text, comment_date) VALUES
(1, 1, 2, 'Good luck with your project!', '2024-03-06'),
(2, 1, 3, 'Sounds exciting!', '2024-03-06'),
(3, 2, 4, 'SQL is very useful skill.', '2024-03-07'),
(4, 3, 5, 'Totally agree with you!', '2024-03-08'),
(5, 4, 6, 'APIs are fun to build.', '2024-03-09'),
(6, 5, 7, 'React is awesome!', '2024-03-10'),
(7, 6, 8, 'Keep practicing daily!', '2024-03-11'),
(8, 7, 9, 'Nice design work.', '2024-03-12'),
(9, 8, 10, 'Cybersecurity is important.', '2024-03-13'),
(10, 9, 1, 'Machine learning is the future.', '2024-03-14');
select*from comments;

-- Table likes is create
CREATE TABLE likes (
    like_id INT PRIMARY KEY,
    post_id INT,
    user_id INT,
    like_date DATE,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
INSERT INTO likes (like_id, post_id, user_id, like_date) VALUES
(1, 1, 2, '2024-03-06'),
(2, 1, 3, '2024-03-06'),
(3, 2, 1, '2024-03-07'),
(4, 3, 4, '2024-03-08'),
(5, 4, 5, '2024-03-09'),
(6, 5, 6, '2024-03-10'),
(7, 6, 7, '2024-03-11'),
(8, 7, 8, '2024-03-12'),
(9, 8, 9, '2024-03-13'),
(10, 9, 10, '2024-03-14');
select*from likes;

-- Table follows is create
CREATE TABLE follows (
    follower_id INT,
    followee_id INT,
    follow_date DATE,
    PRIMARY KEY (follower_id, followee_id),
    FOREIGN KEY (follower_id) REFERENCES users(user_id),
    FOREIGN KEY (followee_id) REFERENCES users(user_id)
);
INSERT INTO follows (follower_id, followee_id, follow_date) VALUES
(1, 2, '2024-03-01'),
(2, 3, '2024-03-02'),
(3, 4, '2024-03-03'),
(4, 5, '2024-03-04'),
(5, 6, '2024-03-05'),
(6, 7, '2024-03-06'),
(7, 8, '2024-03-07'),
(8, 9, '2024-03-08'),
(9, 10, '2024-03-09'),
(10, 1, '2024-03-10');
select*from comments;
-- Join all the tables 
SELECT 
    u.user_id,
    u.username,
    u.join_date,
    u.bio,
    p.post_id,
    p.user_id,
    p.content,
    p.post_date,
    c.comment_id,
    c.post_id,
    c.user_id,
    c.comment_text,
    c.comment_date,
    l.like_id,
    l.post_id,
    l.user_id,
    l.like_date,
    f.follower_id,
    f.followee_id,
    f.follow_date
FROM users u
JOIN posts p 
    ON u.user_id = p.user_id
JOIN comments c 
    ON p.post_id = c.post_id
JOIN likes l 
    ON p.post_id = l.post_id
JOIN follows f 
    ON u.user_id = f.followee_id;
    
    
-- 1.	Find the total number of posts made by each user.

SELECT 
    u.user_id,
    u.username,
    COUNT(p.post_id) AS total_posts
FROM users u
JOIN posts p 
    ON u.user_id = p.user_id
GROUP BY u.user_id, u.username;


-- 2.	Calculate the average number of likes per post.
SELECT 
    AVG(like_count) AS avg_likes_per_post
FROM (
    SELECT post_id, COUNT(*) AS like_count   -- here we use subquery concept
    FROM likes
    GROUP BY post_id
) AS post_likes;
 
-- 3. Most active user (posts + comments + likes)
SELECT u.user_id, u.username,
       (IFNULL(p.post_count, 0) +
        IFNULL(c.comment_count, 0) +
        IFNULL(l.like_count, 0)) AS total_activity
FROM users u
LEFT JOIN (
    SELECT user_id, COUNT(*) AS post_count
    FROM posts
    GROUP BY user_id
) p ON u.user_id = p.user_id
LEFT JOIN (
    SELECT user_id, COUNT(*) AS comment_count
    FROM comments
    GROUP BY user_id
) c ON u.user_id = c.user_id
LEFT JOIN (
    SELECT user_id, COUNT(*) AS like_count
    FROM likes
    GROUP BY user_id
) l ON u.user_id = l.user_id
ORDER BY total_activity DESC
LIMIT 1;

-- 4. All comments on a specific user's posts
SELECT 
   c.comment_id, 
   c.comment_text, 
   c.comment_date, 
   u.username AS commenter
FROM comments c
JOIN posts p 
ON c.post_id = p.post_id
JOIN users u 
ON c.user_id = u.user_id
WHERE p.user_id = 2;  -- Replace 1 with specific user_id

-- 5. Users who have not made any posts 
SELECT 
  u.user_id, 
  u.username
FROM users u
LEFT JOIN posts p 
ON u.user_id = p.user_id
WHERE p.post_id IS NULL;

-- 6. Post with the highest number of comments
SELECT p.post_id, 
p.content, 
COUNT(c.comment_id) AS total_comments
FROM posts p
LEFT JOIN comments c 
ON p.post_id = c.post_id
GROUP BY p.post_id, p.content
ORDER BY total_comments DESC
LIMIT 1;

-- 7. New followers gained per user per month
SELECT 
	   followee_id AS user_id,
       DATE_FORMAT(follow_date, '%Y-%m') AS month,
       COUNT(*) AS new_followers
FROM follows
GROUP BY followee_id, month
ORDER BY followee_id, month;

-- 8. Users followed by more than 100 people
SELECT 
   followee_id AS user_id, 
   COUNT(*) AS follower_count
FROM follows
GROUP BY followee_id
HAVING COUNT(*) > 100;

-- 9. Top 3 posts with highest engagement (likes + comments)
SELECT p.post_id, p.content,
       (COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id)) AS engagement
FROM posts p
LEFT JOIN likes l ON p.post_id = l.post_id
LEFT JOIN comments c ON p.post_id = c.post_id
GROUP BY p.post_id, p.content
ORDER BY engagement DESC
LIMIT 3;

-- 10. Mutual follows (users who follow each other)
SELECT 
  f1.follower_id AS user1, 
  f1.followee_id AS user2
FROM follows f1
JOIN follows f2 
ON f1.follower_id = f2.followee_id 
AND f1.followee_id = f2.follower_id;
