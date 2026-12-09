-- W17C - Blogger Database Queries
-- Database: blog

-- INSERT 1
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('johnsmith', 'pass', 'Technology blogger',
'John Smith', '2024-01-15', 'john@example.com', 25);

-- INSERT 2
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('sarahj', 'hello123', 'Travel blogger',
'Sarah Johnson', '2023-06-20', 'sarah@example.com', 28);

-- INSERT 3
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('michaelb', 'pass', 'Fitness blogger',
'Michael Brown', '2022-03-10', 'michael@example.com', 32);

-- INSERT 4
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('emilyw', 'emily123', 'Food blogger',
'Emily Wilson', '2021-09-05', 'emily@example.com', 24);

-- INSERT 5
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('davidt', 'pass', 'Sports blogger',
'David Taylor', '2025-02-12', 'david@example.com', 35);

-- INSERT 6
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('oliviam', 'olive456', 'Fashion blogger',
'Olivia Martin', '2019-11-01', 'olivia@example.com', 29);

-- INSERT 7
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('jamesa', 'pass', 'Business blogger',
'James Anderson', '2024-07-18', 'james@example.com', 40);

-- INSERT 8
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('sophial', 'sophia789', 'Lifestyle blogger',
'Sophia Lewis', '2020-08-22', 'sophia@example.com', 22);

-- INSERT 9
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('danielh', 'pass', 'Science blogger',
'Daniel Harris', '2023-12-01', 'daniel@example.com', 31);

-- INSERT 10
INSERT INTO blog.blogger
(username, password, bio, name, created_at, email, age)
VALUES ('avaclark', 'ava123', 'Education blogger',
'Ava Clark', '2026-01-10', 'ava@example.com', 26);

-- SELECT bloggers created after January 1, 2020
SELECT *
FROM blog.blogger
WHERE created_at > '2020-01-01';

-- DELETE bloggers with specified username or email
DELETE FROM blog.blogger
WHERE username = 'test'
   OR email = 'test@test.com';

-- UPDATE passwords
UPDATE blog.blogger
SET password = 'bad_password'
WHERE password = 'pass';