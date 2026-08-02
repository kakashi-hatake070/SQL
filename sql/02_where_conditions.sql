-- ==============================================
-- Assignment: WHERE Clause + Operators (Corrected)
-- ==============================================

-- Q1. Display employees whose job is CLERK.
SELECT *
FROM emp
WHERE job = 'CLERK';

-- Q2. Display employees whose salary is greater than 2000.
SELECT ename, job, sal
FROM emp
WHERE sal > 2000;

-- Q3. Display employees of department 30.
SELECT ename, job, sal
FROM emp
WHERE deptno = 30;

-- Q4. Display employees hired after 1-Jan-1981.
SELECT ename, job, sal, hiredate
FROM emp
WHERE hiredate > DATE '1981-01-01';

-- Q5. Display employees hired before 1-Jan-1987.
SELECT ename, job, sal, hiredate
FROM emp
WHERE hiredate < DATE '1987-01-01';

-- Q6. Display employees where annual salary is greater than 12000.
SELECT ename, job, sal, sal * 12 AS annual_salary
FROM emp
WHERE sal * 12 > 12000;

-- Q7. Display employees whose job is MANAGER.
SELECT ename, job, sal
FROM emp
WHERE job = 'MANAGER';

-- Q8. Display employees whose commission is exactly 1400.
SELECT ename, job, sal, comm
FROM emp
WHERE comm = 1400;

-- Q9. Display employees in department 20 and salary > 1100 and annual salary > 12000.
SELECT ename, sal, sal * 12 AS annual_salary, deptno
FROM emp
WHERE deptno = 20
  AND sal > 1100
  AND sal * 12 > 12000;

-- Q10. Display employees in department 20 or 30.
SELECT *
FROM emp
WHERE deptno IN (20, 30);

-- Q11. Display employees who are ANALYST or belong to dept 10.
SELECT *
FROM emp
WHERE job = 'ANALYST'
   OR deptno = 10;

-- Q12. Display employees who are PRESIDENT or salary is 4000.
SELECT *
FROM emp
WHERE job = 'PRESIDENT'
   OR sal = 4000;

-- Q13. Display employees who are CLERK in dept 10.
SELECT *
FROM emp
WHERE job = 'CLERK'
  AND deptno = 10;

-- Q14. Display employees who are CLERK or MANAGER, or from dept 10.
SELECT *
FROM emp
WHERE job IN ('CLERK', 'MANAGER')
   OR deptno = 10;

-- Q15. Display employees with empno 7902 or 7839.
SELECT *
FROM emp
WHERE empno IN (7902, 7839);

-- Q16. Display employees who are MANAGER, SALESMAN, or CLERK.
SELECT *
FROM emp
WHERE job IN ('MANAGER', 'SALESMAN', 'CLERK');

-- Q17. Display employees with salary between 1250 and 3000.
SELECT *
FROM emp
WHERE sal BETWEEN 1250 AND 3000;

-- Q18. Display employees from dept 10 or 20 hired before 1-Jan-1981.
SELECT ename, sal * 12 AS annual_sal, deptno, hiredate
FROM emp
WHERE hiredate < DATE '1981-01-01'
  AND deptno IN (10, 20);

-- Q19. Display employees who are MANAGER or CLERK and from dept 10 or 30.
SELECT ename, job, sal, deptno
FROM emp
WHERE job IN ('MANAGER', 'CLERK')
  AND deptno IN (10, 30);

-- Q20. Display employees with salary between 1000 and 4000 and annual salary > 15000.
SELECT e.*, sal * 12 AS annual_salary
FROM emp e
WHERE sal BETWEEN 1000 AND 4000
  AND sal * 12 > 15000;

-- Q21. Display employees where commission is NULL.
SELECT *
FROM emp
WHERE comm IS NULL;

-- Q22. Display employees where manager is NULL.
SELECT *
FROM emp
WHERE mgr IS NULL;

-- Q23. Display SALESMAN in dept 30 and salary > 2450.
SELECT *
FROM emp
WHERE job = 'SALESMAN'
  AND deptno = 30
  AND sal > 2450;

-- Q24. Display ANALYST in dept 20 and salary > 2500.
SELECT *
FROM emp
WHERE job = 'ANALYST'
  AND deptno = 20
  AND sal > 2500;

-- Q25. Display employees whose name starts with S or A.
SELECT *
FROM emp
WHERE ename LIKE 'S%'
   OR ename LIKE 'A%';

-- Q26. Display employees not in dept 10 and 20.
SELECT *
FROM emp
WHERE deptno NOT IN (10, 20);

-- Q27. Display employees whose name does not start with S.
SELECT *
FROM emp
WHERE ename NOT LIKE 'S%';

-- Q28. Display employees where manager exists and deptno is 10.
SELECT *
FROM emp
WHERE mgr IS NOT NULL
  AND deptno = 10;

-- Q29. Display CLERK employees with NULL commission.
SELECT *
FROM emp
WHERE job = 'CLERK'
  AND comm IS NULL;

-- Q30. Display employees from dept 30 except names ending with ES or R.
SELECT *
FROM emp
WHERE deptno = 30
  AND ename NOT LIKE '%ES'
  AND ename NOT LIKE '%R';
