-- queries.sql
-- Write your SQL query below each prompt.
--
-- Setup: run the seed file first to create blog_db.
--   Mac:       psql -f setup.sql
--   Windows:   sudo -u postgres psql -f setup.sql
--
-- Then connect to the database:
--   Mac:       psql blog_db
--   Windows:   sudo -u postgres psql blog_db
--
-- You can also open this file in TablePlus and run queries from there.
-- ============================================================
-- Part 1: SELECT — Basic Reads
-- ============================================================
-- 1. Select all columns from all users.
SELECT
    *
FROM
    users;

-- 2. Select only the title and body from all posts.
SELECT
    title,
    body
FROM
    posts;

-- 3. Select all columns from all posts, ordered by created_at from newest to oldest.
SELECT
    *
FROM
    posts
ORDER BY
    created_at DESC;

-- ============================================================
-- Part 2: WHERE — Filtering Data
-- ============================================================
-- 4. Select all posts written by the user with user_id = 2.
SELECT
    *
FROM
    posts
WHERE
    user_id = 2;

-- 5. Select all users whose username starts with the letter 'a'.
SELECT
    *
FROM
    users
GROUP BY
    user_id
HAVING
    LEFT (username, 1) = 'a';

-- ============================================================
-- Part 3: Aggregates — COUNT, GROUP BY, HAVING
-- ============================================================
-- 6. Count the total number of posts in the table.
--    Name the result column total_posts.
SELECT
    COUNT(*) AS total_posts
FROM
    posts;

-- 7. Count how many posts each user has written.
--    Show user_id and the count. Name the count column post_count.
SELECT
    user_id,
    COUNT(*) AS post_count
FROM
    posts
GROUP BY
    user_id;

-- 8. Show only the user_id values for users who have written more than 2 posts.
--    Include the post count. Name the count column post_count.
SELECT
    user_id,
    COUNT(*) AS post_count
FROM
    posts
GROUP BY
    user_id
HAVING
    COUNT(*) > 2;

-- ============================================================
-- Part 4: JOIN Queries
-- ============================================================
-- 9. Show each post's title and the username of its author.
--    Only include posts that have a matching user (use INNER JOIN).
--    Show title and username.
SELECT
    title,
    username
FROM
    posts
    INNER JOIN users ON users.user_id = posts.post_id;

-- 10. Show all users and their post count, including users who have
--     written zero posts (use LEFT JOIN).
--     Show username and post_count. Order by post_count descending.
SELECT
    username,
    COUNT(*) AS post_count
FROM
    posts
    LEFT JOIN users ON users.user_id = posts.post_id
GROUP BY
    username
ORDER BY
    post_count DESC;

-- 11. Show the name of every tag associated with the post titled
--     'Getting Started with SQL'.
--     Show only the tag name column.
SELECT
    name
FROM
    tags
    INNER JOIN post_tags ON tags.tag_id = post_tags.post_id
    INNER JOIN posts ON post_tags.tag_id = posts.post_id
WHERE
    posts.title = 'Getting Started with SQL';

-- 12. Show the title and author username of every post that has
--     the tag 'javascript'.
--     Show title and username.
-- All posts with a given tag, including the author's username
SELECT
    title,
    username
FROM
    posts
    INNER JOIN post_tags ON posts.post_id = post_tags.post_id
    INNER JOIN tags ON post_tags.tag_id = tags.tag_id
    INNER JOIN users ON posts.user_id = users.user_id
WHERE
    tags.name = 'javascript';

-- 13. Show each tag name and how many posts use it.
--     Name the count column post_count.
--     Order by post_count from highest to lowest.
SELECT
    name,
    COUNT(*) AS post_count
FROM
    posts
    INNER JOIN post_tags ON posts.post_id = post_tags.post_id
    INNER JOIN tags ON post_tags.tag_id = tags.tag_id
GROUP BY
    name
ORDER BY
    post_count DESC;

-- 14. Show the title of every post that has no tags.
--     Hint: use a LEFT JOIN on post_tags and filter for NULL.
SELECT
    title
FROM
    posts
    LEFT JOIN post_tags ON posts.post_id = post_tags.post_id
    LEFT JOIN tags ON post_tags.tag_id = tags.tag_id
WHERE
    tags.tag_id IS NULL;

-- ============================================================
-- Part 5: INSERT, UPDATE, DELETE — Modifying Data
-- ============================================================
-- 15. Insert a new user with username 'grace_h' and email 'grace@example.com'.
INSERT INTO
    users (username, email)
VALUES
    ('grace_h', 'grace@example.com');

-- 16. Update the title of the post with post_id = 7 to
--     'CSS Grid vs Flexbox: A Complete Guide'.
UPDATE posts
SET
    title = 'CSS Grid vs Flexbox: A Complete Guide'
WHERE
    post_id = 7;

-- 17. Delete the tag with tag_id = 6.
DELETE FROM tags
WHERE
    tag_id = 6;