/*
Medium

Topics
premium lock icon
Companies
SQL Schema
Pandas Schema
Table: Logs

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| num         | varchar |
+-------------+---------+
In SQL, id is the primary key for this table.
id is an autoincrement column starting from 1.
 

Find all numbers that appear at least three times consecutively.

Return the result table in any order.
*/

SELECT DISTINCT l.num AS ConsecutiveNums
FROM Logs l
JOIN (
    SELECT l1.id AS id, l1.num AS num
    FROM Logs l1
    JOIN Logs l2
    ON l2.id = l1.id + 1
    AND l1.num = l2.num
) l3
ON l3.id + 2 = l.id 
AND l.num = l3.num