/*
Write these queries yourself:
1. Find employees earning less than 60,000.
2. Find employees aged 25 or older.
3. Find employees belonging to Finance or Marketing.
4. Find employees in Engineering earning at least 65,000.
5. Find employees who are not in Engineering and earn more than 50,000.
*/

SELECT * FROM employees;

SELECT *
FROM employees
WHERE salary < 60000;

SELECT *
FROM employees
WHERE age >= 25;

SELECT *
FROM employees
WHERE department = 'Finance' 
OR department = 'Marketing';

SELECT *
FROM employees
WHERE department = 'Engineering' 
AND salary >= 65000;

SELECT *
FROM employees
WHERE department <> 'Engineering' 
AND salary > 50000;

/*
Write these queries:
1. Find employees whose names start with S.
2. Find employees whose names end with n.
3. Find employees whose names contain a, ignoring case.
4. Find employees whose names have exactly five characters.
5. Find employees whose names do not start with A, ignoring case.
*/

SELECT *
FROM employees
WHERE name LIKE 'S%';

SELECT *
FROM employees
WHERE name LIKE '%n';

/*
SELECT *
FROM employees
WHERE name ILIKE '%a%'; 
*/
--breaks sqltools autocomplete

SELECT *
FROM employees
WHERE name LIKE '_____';

/*
SELECT *
FROM employees
WHERE name NOT ILIKE 'A%';
*/
--breaks sqltools autocomplete

/*
Assume Alex has a NULL department.
1. Retrieve all employees with missing departments.
2. Retrieve employees with assigned departments.
3. Display NULL departments as 'Unassigned' without modifying the table.
4. Write a query that returns NULL when salary is zero.
5. Explain why department = NULL doesn't work.
*/

SELECT *
FROM employees 
where department IS NULL;

SELECT *
FROM employees 
where department IS NOT NULL;

SELECT 
    name,
    COALESCE(department, 'Unassigned') AS department
FROM employees;

SELECT 
    name,
    NULLIF(salary, 0) AS salary
FROM employees;

-- comparison op with NULL returns UNKNOWN not TRUE or FALSE

/*
Practice
1. Retrieve employees ordered by age, youngest first.
2. Retrieve employees ordered by joining date, newest first.
3. Retrieve employees ordered by department alphabetically and salary descending within each department.
4. Retrieve employees ordered by department with NULL values first.
*/

SELECT *
FROM employees
ORDER BY age;

SELECT *
FROM employees
ORDER BY joining_date DESC;

SELECT *
FROM employees
ORDER BY department ASC, salary DESC;

SELECT *
FROM employees
ORDER BY department DESC;

/*
Using your employees table:
1. Find the total number of employees.
2. Find the average salary, rounded to 2 decimal places.
3. Find the highest and lowest salary in the company in one query.
4. Count how many employees have a non-NULL department.
5. Find the total salary of employees whose department is IT.
*/

SELECT COUNT(*)
FROM employees;

SELECT ROUND(AVG(salary),2)
FROM employees;

SELECT MIN(salary), MAX(salary)
FROM employees;

SELECT COUNT(department)
FROM employees;

SELECT SUM(salary)
FROM employees
WHERE department = 'IT';

-- Find departments that have at least 2 employees.

SELECT department, COUNT(*)
FROM employees
GROUP BY department
HAVING COUNT(*) >= 2;

/*
Use your employees table.
1. Find the total number of employees and the number of employees with a non-NULL department.
2. Find the average salary for each department, rounded to 2 decimal places.
3. Find departments where the total salary exceeds 100,000.
4. Find departments with at least 2 employees, excluding employees whose department is NULL.
5. Display employee names and their departments. Replace NULL departments with 'Unassigned'.
6. Find the highest and lowest salary among employees in the Finance department.
7. Find departments where the average salary is greater than the company's overall average salary.
8. Count employees with a salary greater than the average salary of all employees.
*/

SELECT 
    COUNT(*) AS total_emp,
    COUNT(department) AS emp_with_dept
FROM employees;

SELECT department, ROUND(AVG(salary),2)
FROM employees
GROUP BY department;

SELECT department
FROM employees
GROUP BY department
HAVING SUM(salary)>100000;

SELECT department, COUNT(department)
FROM employees
GROUP BY department
HAVING COUNT(department) >= 2;

SELECT name, COALESCE(department, 'Unassigned') AS department
FROM employees;

SELECT MIN(salary), MAX(salary)
FROM employees
WHERE department = 'Finance';

/*
-- nesting is breaking autocomplete
SELECT department, AVG(salary)
FROM employees
GROUP BY department
HAVING AVG(salary) > (
    SELECT AVG(salary) 
    FROM employees
);

SELECT COUNT(*), AVG(salary) AS avg_sal
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
*/

/*
Using customers and customer_orders:
1. Display all customers, including those without orders.
2. Display only customers who have placed orders.
3. Display all orders, including orders whose customer doesn't exist.
4. Display all customers and all orders, whether they match or not.
5. Find customers who have never placed an order.
*/

SELECT *
FROM customers c
LEFT JOIN customer_orders co
ON c.customer_id = co.customer_id;

SELECT *
FROM customers c
INNER JOIN customer_orders co
ON c.customer_id = co.customer_id;

SELECT *
FROM customers c
RIGHT JOIN customer_orders co
ON c.customer_id = co.customer_id;

SELECT *
FROM customers c
FULL OUTER JOIN customer_orders co
ON c.customer_id = co.customer_id;

SELECT *
FROM customers c
LEFT JOIN customer_orders co
ON c.customer_id = co.customer_id
WHERE co.customer_id IS NULL;

/*
Using customers, customer_orders, and staff:
1. Display customer names alongside their total number of orders. Include customers with zero orders.
2. Find customers who have placed at least one order worth more than 2,000.
3. Display employees whose salary is lower than their manager's salary.
4. Find orders that don't have a matching customer.
5. Display every possible customer-order combination.
*/


SELECT 
    c.customer_name, 
    COUNT(co.customer_id) AS orders_count
FROM customers c
LEFT JOIN customer_orders co
ON c.customer_id = co.customer_id
GROUP BY c.customer_id, c.customer_name;


SELECT c.customer_id, c.customer_name, co.amount
FROM customers c
INNER JOIN customer_orders co 
ON c.customer_id = co.customer_id
WHERE co.amount > 2000;

-- 3rd our table doesnt have managers

SELECT order_id
FROM customer_orders co
LEFT JOIN customers c
ON co.customer_id = c.customer_id
WHERE c.customer_id IS NULL; 

SELECT *
FROM customers c
CROSS JOIN customer_orders co;
