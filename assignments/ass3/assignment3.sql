-- Assignment 3: WHERE conditions (basic filters)
SELECT ename, job, sal
FROM emp
WHERE sal > 2000;

SELECT ename, job, sal
FROM emp
WHERE deptno = 30;

SELECT ename, job, sal, hiredate
FROM emp
WHERE hiredate > DATE '1981-01-01';

SELECT ename, job, sal, hiredate
FROM emp
WHERE hiredate < DATE '1987-01-01';

SELECT ename, job, sal, sal * 12 AS annual_salary
FROM emp
WHERE sal * 12 > 12000;

