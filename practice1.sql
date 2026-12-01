select * from employees;
select name , salary from employees;

select name from employees 
where department ='IT';

select name from employees 
where salary > 40000;

select name from employees 
where name like 'S%';

select name from employees
where salary between 30000 and 45000;

select name from employees
where department != 'HR';

Select name from employees
order by salary  desc;

select  name from employees 
limit 2 offset 2;

select name from employees
order by salary asc 
limit 3;

SELECT COUNT(*) FROM employees;

SELECT COUNT(*) 
FROM employees
WHERE department = 'IT';

SELECT SUM(salary) FROM employees;

SELECT  department, name
FROM employees
GROUP BY department,name;

SELECT department, SUM(salary) as total
FROM employees
GROUP BY department
having sum(salary)>80000;

SELECT department, AVG(salary)
FROM employees
WHERE city = 'Bangalore'
GROUP BY department
HAVING AVG(salary) > 30000;

-- Find departments having more than 2 employees.
select department ,count(*) from employees
group by department 
having count(*) >2;

select department ,avg(salary) as average from employees
group by department 
having average >40000;

-- Find departments whose total salary exceeds 100000.
select department ,sum(salary) as total_sal from employees
group by department 
having total_sal >100000;

-- Find cities having more than 2 employees.
select city ,count(*)  from employees
group by city
having count(*)>2;

-- Find departments having at least 3 employees and an average salary above 35000.
select department ,count(*), avg(salary) from employees
group by department 
having count(*)>2 and avg(salary)>35000;

-- Find departments with more than 1 employee, considering only employees earning above 35000.
select department ,count(*) from employees
where salary>35000
group by department 
having count(*)>1 ;









