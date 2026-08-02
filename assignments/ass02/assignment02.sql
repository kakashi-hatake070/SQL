-- Assignment 2 (10 Questions): WHERE Basics

-- Q1
SELECT *
FROM emp
WHERE job = 'CLERK';

-- Q2
SELECT ename, job, sal
FROM emp
WHERE sal > 2000;

-- Q3
SELECT ename, job, sal
FROM emp
WHERE deptno = 30;

-- Q4
SELECT ename, job, sal, hiredate
FROM emp
WHERE hiredate > DATE '1981-01-01';

-- Q5
SELECT ename, job, sal, hiredate
FROM emp
WHERE hiredate < DATE '1987-01-01';

-- Q6
SELECT ename, job, sal, sal * 12 AS annual_salary
FROM emp
WHERE sal * 12 > 12000;

-- Q7
SELECT ename, job, sal
FROM emp
WHERE job = 'MANAGER';

-- Q8
SELECT ename, job, sal, comm
FROM emp
WHERE comm = 1400;

-- Q9
SELECT ename, sal, sal * 12 AS annual_salary, deptno
FROM emp
WHERE deptno = 20
  AND sal > 1100
  AND sal * 12 > 12000;

-- Q10
SELECT *
FROM emp
WHERE deptno IN (20, 30);
