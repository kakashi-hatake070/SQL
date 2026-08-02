-- Assignment 4 (10 Questions): LIKE / NULL / NOT IN

-- Q1
SELECT *
FROM emp
WHERE comm IS NULL;

-- Q2
SELECT *
FROM emp
WHERE mgr IS NULL;

-- Q3
SELECT *
FROM emp
WHERE job = 'SALESMAN'
  AND deptno = 30
  AND sal > 2450;

-- Q4
SELECT *
FROM emp
WHERE job = 'ANALYST'
  AND deptno = 20
  AND sal > 2500;

-- Q5
SELECT *
FROM emp
WHERE ename LIKE 'S%'
   OR ename LIKE 'A%';

-- Q6
SELECT *
FROM emp
WHERE deptno NOT IN (10, 20);

-- Q7
SELECT *
FROM emp
WHERE ename NOT LIKE 'S%';

-- Q8
SELECT *
FROM emp
WHERE mgr IS NOT NULL
  AND deptno = 10;

-- Q9
SELECT *
FROM emp
WHERE job = 'CLERK'
  AND comm IS NULL;

-- Q10
SELECT *
FROM emp
WHERE deptno = 30
  AND ename NOT LIKE '%ES'
  AND ename NOT LIKE '%R';
