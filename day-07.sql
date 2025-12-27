-- SQL Advent Calendar - Day 7
-- Title: Snowflake Types Count
-- Difficulty: easy
--
-- Question:
-- Frosty wants to know how many unique snowflake types were recorded on the December 24th, 2025 storm. Can you help him?
--
-- Frosty wants to know how many unique snowflake types were recorded on the December 24th, 2025 storm. Can you help him?
--

-- Table Schema:
-- Table: snowfall_log
--   flake_id: INT
--   flake_type: VARCHAR
--   fall_time: TIMESTAMP
--

-- My Solution:

with CTE as (
select flake_type, Count(Distinct flake_type) as ct 
from (Select *,  date(fall_time) as fall_date 
  from snowfall_log ) as temp
where fall_date = "2025-12-24"
group by flake_type)
select count(flake_type) from CTE
