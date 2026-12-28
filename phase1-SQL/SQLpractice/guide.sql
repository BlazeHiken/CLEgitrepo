-- retrieves all columns
SELECT * 
FROM employees;

-- retrieves 2 columns
SELECT name, salary
FROM employees;

-- retrieves and renames columns (column alias)
SELECT
    name AS employee_name,
    salary AS monthly_salary
FROM employees;

-- dynamically make new columns at retrieve
SELECT
    name,
    salary,
    salary * 12 AS annual_salary
FROM employees;

-- retrieve column but remove duplicates
SELECT DISTINCT department
FROM employees;

-- distinct combo, duplicates of each exist but no duplicate combos
SELECT DISTINCT department, age
FROM employees;

-- filtering retrieve by where condition
SELECT *
FROM employees
WHERE salary > 60000;

-- no == in sql
SELECT *
FROM employees
WHERE department = 'Engineering';

-- <> and != show everything except that
SELECT *
FROM employees
WHERE department <> 'HR';

-- logical op and,or for multi condition
SELECT *
FROM employees
WHERE department = 'Engineering'
AND salary > 60000;

-- logical not to reverse, same as !=, <>
SELECT *
FROM employees
WHERE NOT department = 'HR';

-- use parenthesis to maintain operation sequence
SELECT *
FROM employees
WHERE department = 'Engineering'
AND (salary > 60000 OR age < 26);

-- instead of multiple ORs
SELECT *
FROM employees
WHERE department IN ('Finance', 'Marketing', 'HR');

-- to exclude multiple
SELECT *
FROM employees
WHERE department NOT IN ('Engineering', 'HR', 'Finance');

-- between for range in a and b, inclusive of a and b
-- better than x >= a AND x <= b
SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 70000;

-- all in range out of this
SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 70000;

-- pattern matching (LIKE)
-- A% means starts with A, case sensitive
SELECT *
FROM employees
WHERE name LIKE 'A%';
-- %a means ending with a
SELECT *
FROM employees
WHERE name LIKE '%a';
-- %an% means contains 'an' in it
SELECT *
FROM employees
WHERE name LIKE '%an%';
-- find names with exactly this many characters, each underscore is a char
SELECT *
FROM employees
WHERE name LIKE '____';

/*
-- ILIKE is case insensitive, only works in postgres
SELECT *
FROM employees
WHERE name ILIKE 'a%'; never use ILIKE, it ruins the sqltools parser
*/

-- mimic ILIKE, works in every major rdbms
SELECT *
FROM employees
WHERE LOWER(name) LIKE 'a%';

--NULL handling
-- finds records with null value in dept
-- use 'IS NULL' and not '= NULL' because any comparison op with NULL produces UNKNOWN and not TRUE 
SELECT *
FROM employees
WHERE department IS NULL;
-- 0,'','NULL', FALSE are not NULL

-- rows having dept value
SELECT *
FROM employees
WHERE department IS NOT NULL;

-- returns dept if not null else returns unassigned
SELECT
    name,
    COALESCE(department, 'Unassigned') AS department
FROM employees;
-- returns salary if not null else returns 0
SELECT
    name,
    COALESCE(salary, 0) AS salary
FROM employees;
-- only changes display, doesnt modify table
-- not using AS makes the colname coalesce

-- returns null if both val equal else returns first val
SELECT NULLIF(10, 10);
SELECT NULLIF(10, 20);
-- use case, this causes zero div error if sal=0
SELECT 
    salary / salary AS saldiv 
FROM employees;
-- prevent it using nullif, 0 becomes null and sal/sal returns null instead of zero div err
SELECT 
    salary / NULLIF(salary, 0) AS saldiv 
FROM employees;
-- not using AS makes the colname nullif

--ordering
/*
- Numbers: smallest to largest.
- Text: alphabetical order.
- Dates: oldest to newest.
*/
--ordered by sal, default is ascending ASC
SELECT *
FROM employees
ORDER BY salary;
-- order by name desc
SELECT *
FROM employees
ORDER BY name DESC;
-- null goes at the end in asc
SELECT *
FROM employees
ORDER BY department ASC;
/*
-- nulls first puts nulls first while maintaining order, nulls last does the opposite for desc
SELECT *
FROM employees
ORDER BY department ASC NULLS FIRST; nulls first breaks sqltools
*/
-- sequential multiple reorder
SELECT *
FROM employees
ORDER BY department ASC, salary ASC;
-- can put column index instead of colname, no one uses this
SELECT name, salary, age
FROM employees
ORDER BY 2 DESC;

-- limit of returned record count, returns only first 5
SELECT *
FROM employees
LIMIT 5;

/*
-- returns all except first 5
SELECT *
FROM employees
OFFSET 5; breaks parser autocomplete
*/

--Aggregate func
-- counts total rows
SELECT COUNT(*) AS total_employees -- colname count if no alias
FROM employees;
-- counts total non null dept rows
SELECT COUNT(department)
FROM employees;
-- adds non null values of numeric columns, colname sum
SELECT SUM(salary)
FROM employees;
-- avg of non null values of numeric column
SELECT AVG(salary) -- too many decimal values
FROM employees;
SELECT ROUND(AVG(salary),2) -- round to only 2 decimals
FROM employees;
-- min and max of numeric column, works on dates and text too
SELECT MIN(salary), MAX(salary)
FROM employees;

--groupby uses aggregate funcs on groups, not on whole table
SELECT department, ROUND(AVG(salary),2)
FROM employees
GROUP BY department;
-- can only select aggregated columns and only non aggregated columns selectable are the ones in group by
SELECT department, name, ROUND(AVG(salary),2)
FROM employees
GROUP BY department, name;
-- the order is random in this case

-- having filters grouped results
SELECT department, AVG(salary)
FROM employees
GROUP BY department
HAVING AVG(salary) > 70000;
-- having can use both aggregate and non aggregate conditions
SELECT department, AVG(salary)
FROM employees
GROUP BY department
HAVING AVG(salary) > 70000
AND department <> 'Engineering';

-- joins, made new tables
SELECT *
FROM customers; 

SELECT *
FROM customer_orders;

-- show combined table from multi tables
-- inner join, join condition matches in both tables
-- inner is default for JOIN
SELECT * -- will show the joining column twice
FROM customers c
INNER JOIN customer_orders o
ON c.customer_id = o.customer_id;
-- to explicitly declare columns to display
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.amount
FROM customers c
INNER JOIN customer_orders o
ON c.customer_id = o.customer_id;

-- left join, every join condition match plus rest of the id in left table with null values on right
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.amount
FROM customers c
LEFT JOIN customer_orders o
ON c.customer_id = o.customer_id;

-- right join, every join condition match plus rest of the id in right table with null values on left
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.amount
FROM customers c
RIGHT JOIN customer_orders o
ON c.customer_id = o.customer_id;

-- full outer join is union of both left and right joins
SELECT
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.amount
FROM customers c
FULL OUTER JOIN customer_orders o
ON c.customer_id = o.customer_id;
-- order of unmatched rows not guaranteed

-- self join means joining table on itself, self join isnt a keyword
-- eg emp has manager id, manager is also an emp

-- cross join, every row of table 1 joined with every row of table 2
SELECT
    c.customer_name,
    o.order_id
FROM customers c
CROSS JOIN customer_orders o;

-- Set ops
-- union merges result of two queries, num of columns should be equal
SELECT customer_name
FROM customers
UNION
SELECT name
FROM employees;
-- union all, keeps duplicates in union
SELECT customer_name
FROM customers
UNION ALL
SELECT name
FROM employees;
-- intersect only shows data common to both queries
SELECT customer_name
FROM customers
INTERSECT
SELECT name
FROM employees;
-- except, keeps all from first query while removing what appears in 2nd query also
SELECT name
FROM employees
EXCEPT
SELECT customer_name
FROM customers;

-- subqueries

-- scalar subquery - inner query returns one value ie one col one row
-- Find employees earning more than the company's average salary.
SELECT name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- multi-row subquery - inner query returns a col filtered or complete
-- IN, ANY, ALL

-- IN - checks if it exists in returned rows
SELECT name, department
FROM employees
WHERE department IN (
    SELECT department
    FROM employees
    WHERE salary > 50000
);

-- ANY - any row val used as scalar, atleast 1 should be true
SELECT name, salary
FROM employees
WHERE salary > ANY (
    SELECT salary
    FROM employees
    WHERE department = 'Finance'
);
-- emp having more sal than atleast one emp of finance

-- ALL - should be true for all returned rows
SELECT name, salary
FROM employees
WHERE salary > ALL (
    SELECT salary
    FROM employees
    WHERE department = 'Finance'
);
-- emp having more sal than every emp of finance

-- correlated subquery - inner query depends on outer query
SELECT e1.name, e1.department, e1.salary
FROM employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department = e1.department
);
-- here we need to know the dept of outer

-- subqueries in FROM - derived temp tables
SELECT *
FROM (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
) AS dept_avg -- this is the temp table
WHERE avg_salary > 40000; -- extra filter on the temp table

-- subqueries in SELECT
SELECT
    e.name,
    e.department,
    e.salary,
    (
        SELECT ROUND(AVG(e2.salary),2)
        FROM employees e2
        WHERE e2.department = e.department
    ) AS dept_avg,
    ROUND(e.salary - (
        SELECT AVG(e2.salary)
        FROM employees e2
        WHERE e2.department = e.department
    ),2) AS salary_difference
FROM employees e;

-- CTE - common table expression
-- makes a temp table
-- syntax
WITH cte_name AS (
    SELECT ...
)
SELECT *
FROM cte_name;

-- use
WITH dept_avg AS (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
)
SELECT *
FROM dept_avg
WHERE avg_salary > 40000;

-- multiple cte
WITH dept_avg AS (
    SELECT department, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department
),
company_avg AS (
    SELECT AVG(salary) AS avg_salary
    FROM employees
)
SELECT d.department, ROUND(d.avg_salary, 2)
FROM dept_avg d
CROSS JOIN company_avg c
WHERE d.avg_salary > c.avg_salary;

-- recursive cte
WITH RECURSIVE cte_name AS (
    -- Anchor query
    SELECT ...

    UNION ALL

    -- Recursive query
    SELECT ...
    FROM table_name
    JOIN cte_name ON ...
)
SELECT *
FROM cte_name;
-- example
WITH RECURSIVE numbers AS (
    SELECT 1 AS num

    UNION ALL

    SELECT num + 1
    FROM numbers
    WHERE num < 5
)
SELECT *
FROM numbers;

-- window function
SELECT
    name,
    department,
    salary,
    AVG(salary) OVER ( -- over defines the window
        PARTITION BY department -- the window is all rows having same dept
    ) AS dept_avg
FROM employees;
-- used when aggregate is needed in a row, group by only gives the value once

-- by using order by, we order the col in every partition
-- in this case whole partition isnt considered, aggregate is on a running window, window keeps increases per row
SELECT
    name,
    department,
    salary,
    SUM(salary) OVER (
        PARTITION BY department
        ORDER BY salary
    ) AS running_total
FROM employees;
-- sum in order by is running sum
-- avg in order by is running avg

SELECT
    name,
    salary,
    ROW_NUMBER() OVER ( -- unique number every row
        PARTITION BY department
        ORDER BY salary DESC
    ) AS row_num,
    RANK() OVER ( -- tied rows share rank, next rank skipped
        PARTITION BY department
        ORDER BY salary DESC
    ) AS salary_rank,
    DENSE_RANK() OVER ( -- tied rows share rank, no rank skipped 
        PARTITION BY department
        ORDER BY salary DESC
    ) AS dense_salary_rank
FROM employees;

SELECT
    name,
    salary,
    LAG(salary) OVER (ORDER BY salary) AS previous_salary,
    LEAD(salary) OVER (ORDER BY salary) AS next_salary
FROM employees;
-- NULL if no prev or next