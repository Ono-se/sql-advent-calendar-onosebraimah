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

WITH ranked AS(
  SELECT 
    u.user_name, 
    DATE(n.sent_at) AS messages_sent,
    COUNT(n.sender_id) AS count_messages,
    RANK() OVER (PARTITION BY DATE(n.sent_at) 
      ORDER BY COUNT(n.sender_id) DESC) AS rank_per_day
  FROM npn_users AS u
  LEFT JOIN npn_messages AS n
    ON u.user_id = n.sender_id
  GROUP BY u.user_name, DATE(n.sent_at)
)

SELECT * 
FROM ranked
WHERE rank_per_day = 1;
