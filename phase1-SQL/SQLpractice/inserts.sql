INSERT INTO employees VALUES
(1, 'Alex', 'Engineering', 65000, 25, '2023-01-15'),
(2, 'Sarah', 'HR', 45000, 28, '2022-06-10'),
(3, 'John', 'Engineering', 80000, 30, '2021-03-20'),
(4, 'Emma', 'Marketing', 55000, 26, '2023-08-05'),
(5, 'Mike', 'Finance', 70000, 32, '2020-11-12'),
(6, 'David', 'Engineering', 60000, 24, '2024-02-01'),
(7, 'Lisa', 'HR', 48000, 29, '2022-09-18'),
(8, 'Ryan', 'Marketing', 52000, 27, '2023-04-22'),
(9, 'Sophia', 'Finance', 75000, 31, '2021-12-03'),
(10, 'Daniel', 'Engineering', 90000, 35, '2019-07-14');

UPDATE employees
SET department = NULL
WHERE employee_id = 1;

UPDATE employees
SET salary = 0
WHERE employee_id = 1;

INSERT INTO customers VALUES
(1, 'Alex', 'Pune'),
(2, 'John', 'Mumbai'),
(3, 'Sarah', 'Delhi'),
(4, 'Mike', 'Pune'),
(5, 'Emma', 'Bangalore');

INSERT INTO customer_orders VALUES
(101, 1, 2500),
(102, 1, 1500),
(103, 2, 3000),
(104, 4, 4500),
(105, 7, 2000);