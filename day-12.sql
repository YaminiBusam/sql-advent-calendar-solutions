-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH cte AS (
  SELECT
    u.user_name,
    COUNT(s.message_id) AS count_messages,
    DATE(s.sent_at)         AS sent_date
  FROM npn_users u
  JOIN npn_messages s
    ON u.user_id = s.sender_id
  GROUP BY u.user_name, DATE(s.sent_at)
)
SELECT user_name, count_messages, sent_date
FROM (
  SELECT
    user_name,
    count_messages,
    sent_date,
    RANK() OVER (PARTITION BY sent_date ORDER BY count_messages DESC) AS rnk
  FROM cte
) t
WHERE rnk = 1
ORDER BY sent_date, user_name;
