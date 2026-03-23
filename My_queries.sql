
--              SQL ASSIGNMENT  



-- QUESTION 1:
-- Find three (3) employees who have the second highest salary from the employee table.


SELECT EMP_ID, FIRST_NAME, LAST_NAME, salary, TITLE
FROM employee
WHERE salary = (
    SELECT MAX(salary)
    FROM employee
    WHERE salary < (
        SELECT MAX(salary)
        FROM employee
    )
)
LIMIT 3;




-- QUESTION 2:
-- Find the second highest salary from the employee table using a subquery.


SELECT MAX(salary) AS second_highest_salary
FROM employee
WHERE salary < (
    SELECT MAX(salary)
    FROM employee
);




-- QUESTION 3:
-- Find the pending balance from the account table where:
-- a. Show the average pending balance
-- b. The account status should be active
-- c. Group the results by OPEN_BRANCH_ID
-- d. Show only those branches where the pending balance is below 4300

SELECT
    OPEN_BRANCH_ID,
    AVG(PENDING_BALANCE) AS avg_pending_balance
FROM account
WHERE STATUS = 'ACTIVE'
GROUP BY OPEN_BRANCH_ID
HAVING AVG(PENDING_BALANCE) < 4300;




-- QUESTION D:
-- Write a pagination query and explain how it works.


SELECT *
FROM employee
ORDER BY EMP_ID
LIMIT 5 OFFSET 0;

-- Explanation:
/* Pagination is a technique that splits a large result set into
  smaller, fixed-size "pages" and returns only one page at a time.
  This avoids loading thousands of rows at once, which improves
  both performance and user experience (e.g., showing 5 employees
  per page in a web application).
*/
-- LIMIT defines how many rows are returned.
-- OFFSET defines where to start.

-- Example:
-- Page 1 → LIMIT 5 OFFSET 0
-- Page 2 → LIMIT 5 OFFSET 5
-- Page 3 → LIMIT 5 OFFSET 10




-- QUESTION E:
-- Find the total number of branches including the head branch.


SELECT COUNT(*) AS total_branches_including_head
FROM branch;



-- ============================================================
--                        END OF FILE
-- ============================================================
