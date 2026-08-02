-- Assignment 6: GROUP BY and HAVING
SELECT deptno, COUNT(*) AS clerk_count
FROM emp
WHERE job = 'CLERK'
GROUP BY deptno
HAVING COUNT(*) >= 2;

SELECT deptno, COUNT(*) AS emp_count, SUM(sal) AS total_salary
FROM emp
GROUP BY deptno
HAVING COUNT(*) >= 4;

SELECT job, COUNT(*) AS count_emp, SUM(sal) AS total_sal
FROM emp
WHERE sal > 1200
GROUP BY job
HAVING SUM(sal) > 3800;

SELECT sal, COUNT(*) AS sal_frequency
FROM emp
GROUP BY sal
HAVING COUNT(*) > 1;

