-- Assignment 3 (10 Questions): WHERE Advanced

-- Q1
SELECT *
FROM emp
WHERE job = 'ANALYST'
   OR deptno = 10;

-- Q2
SELECT *
FROM emp
WHERE job = 'PRESIDENT'
   OR sal = 4000;

-- Q3
SELECT *
FROM emp
WHERE job = 'CLERK'
  AND deptno = 10;

-- Q4
SELECT *
FROM emp
WHERE job IN ('CLERK', 'MANAGER')
   OR deptno = 10;

-- Q5
SELECT *
FROM emp
WHERE empno IN (7902, 7839);

-- Q6
SELECT *
FROM emp
WHERE job IN ('MANAGER', 'SALESMAN', 'CLERK');

-- Q7
SELECT *
FROM emp
WHERE sal BETWEEN 1250 AND 3000;

-- Q8
SELECT ename, sal * 12 AS annual_sal, deptno, hiredate
FROM emp
WHERE hiredate < DATE '1981-01-01'
  AND deptno IN (10, 20);

-- Q9
SELECT ename, job, sal, deptno
FROM emp
WHERE job IN ('MANAGER', 'CLERK')
  AND deptno IN (10, 30);

-- Q10
SELECT e.*, sal * 12 AS annual_salary
FROM emp e
WHERE sal BETWEEN 1000 AND 4000
  AND sal * 12 > 15000;
