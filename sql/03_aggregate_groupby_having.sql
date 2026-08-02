-- ==============================================
-- Assignment: Aggregate, GROUP BY, HAVING (Corrected)
-- ==============================================

-- Q1. Count employees with salary < 2000 in dept 10.
SELECT COUNT(*) AS emp_count
FROM emp
WHERE sal < 2000
  AND deptno = 10;

-- Q2. Total salary of CLERK employees.
SELECT SUM(sal) AS total_clerk_salary
FROM emp
WHERE job = 'CLERK';

-- Q3. Average salary of all employees.
SELECT AVG(sal) AS avg_salary
FROM emp;

-- Q4. Count employees whose name starts with A.
SELECT COUNT(*) AS count_name_start_a
FROM emp
WHERE ename LIKE 'A%';

-- Q5. Display CLERK and MANAGER employees.
SELECT ename, job, sal, comm
FROM emp
WHERE job IN ('CLERK', 'MANAGER');

-- Q6. Total salary of employees hired in February.
SELECT SUM(sal) AS total_salary_hired_in_feb
FROM emp
WHERE EXTRACT(MONTH FROM hiredate) = 2;

-- Q7. Display employees whose manager is 7839.
SELECT *
FROM emp
WHERE mgr = 7839;

-- Q8. Department-wise count of CLERKs with count >= 2.
SELECT deptno, COUNT(*) AS clerk_count
FROM emp
WHERE job = 'CLERK'
GROUP BY deptno
HAVING COUNT(*) >= 2;

-- Q9. Department-wise employee count and total salary where count >= 4.
SELECT deptno, COUNT(*) AS emp_count, SUM(sal) AS total_salary
FROM emp
GROUP BY deptno
HAVING COUNT(*) >= 4;

-- Q10. Job-wise count and total salary for salaries > 1200 and total > 3800.
SELECT job, COUNT(*) AS count_emp, SUM(sal) AS total_sal
FROM emp
WHERE sal > 1200
GROUP BY job
HAVING SUM(sal) > 3800;

-- Q11. Show jobs with max salary > 2600.
SELECT job, MAX(sal) AS maximum_sal
FROM emp
GROUP BY job
HAVING MAX(sal) > 2600;

-- Q12. Departments having exactly 2 managers.
SELECT deptno, COUNT(*) AS manager_count
FROM emp
WHERE job = 'MANAGER'
GROUP BY deptno
HAVING COUNT(*) = 2;

-- Q13. Salaries that occur more than once.
SELECT sal, COUNT(*) AS sal_frequency
FROM emp
GROUP BY sal
HAVING COUNT(*) > 1;

-- Q14. Hire dates that occur more than once.
SELECT hiredate, COUNT(*) AS hiredate_frequency
FROM emp
GROUP BY hiredate
HAVING COUNT(*) > 1;

-- Q15. Departments where average salary < 3000.
SELECT deptno, AVG(sal) AS avg_sal
FROM emp
GROUP BY deptno
HAVING AVG(sal) < 3000;

-- Q16. Departments where at least 3 employees have A or S in name.
SELECT deptno
FROM emp
WHERE ename LIKE '%A%'
   OR ename LIKE '%S%'
GROUP BY deptno
HAVING COUNT(*) >= 3;

-- Q17. Jobs where min salary > 1000 and max salary < 5000.
SELECT job, MIN(sal) AS min_sal, MAX(sal) AS max_sal
FROM emp
GROUP BY job
HAVING MIN(sal) > 1000
   AND MAX(sal) < 5000;
