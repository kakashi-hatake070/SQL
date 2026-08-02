-- Assignment 5 (10 Questions): Aggregate Functions

-- Q1
SELECT COUNT(*) AS emp_count_dept10_sal_lt_2000
FROM emp
WHERE sal < 2000
  AND deptno = 10;

-- Q2
SELECT SUM(sal) AS total_clerk_salary
FROM emp
WHERE job = 'CLERK';

-- Q3
SELECT AVG(sal) AS avg_salary
FROM emp;

-- Q4
SELECT COUNT(*) AS count_name_start_a
FROM emp
WHERE ename LIKE 'A%';

-- Q5
SELECT ename, job, sal, comm
FROM emp
WHERE job IN ('CLERK', 'MANAGER');

-- Q6
SELECT SUM(sal) AS total_salary_hired_in_feb
FROM emp
WHERE EXTRACT(MONTH FROM hiredate) = 2;

-- Q7
SELECT *
FROM emp
WHERE mgr = 7839;

-- Q8
SELECT MAX(sal) AS max_salary
FROM emp;

-- Q9
SELECT MIN(sal) AS min_salary
FROM emp;

-- Q10
SELECT COUNT(comm) AS non_null_commission_count
FROM emp;
