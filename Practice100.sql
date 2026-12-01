-- Find the names and salaries of employees earning more than the overall average salary
select name , salary from employees
where salary > (select avg(salary) from employees);

-- 2. Display the three highest-paid employees, showing their names, departments and salaries.
Select name, department, salary from employees
order by salary desc
limit 3;

-- 3. Find the departments whose employee count is greater than 2.
select department from employees
group by department
having count(*)>2;

-- 4. Find employees whose names contain the letter 'a' and whose salary is between 30000 and 50000.