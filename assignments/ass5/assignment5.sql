-- Assignment 5: Aggregate functions
SELECT SUM(sal) AS total_clerk_salary
FROM emp
WHERE job = 'CLERK';

SELECT AVG(sal) AS avg_salary
FROM emp;

SELECT COUNT(*) AS count_name_start_a
FROM emp
WHERE ename LIKE 'A%';

SELECT SUM(sal) AS total_salary_hired_in_feb
FROM emp
WHERE EXTRACT(MONTH FROM hiredate) = 2;

