-- Assignment 8 (10 Questions): Subqueries on EMP - Part 2

-- Q1
SELECT *
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE ename = 'ALLEN')
  AND sal < (SELECT sal FROM emp WHERE ename = 'MILLER');

-- Q2
SELECT *
FROM emp
WHERE deptno = (SELECT deptno FROM emp WHERE ename = 'SMITH');

-- Q3
SELECT *
FROM emp
WHERE job = 'MANAGER'
  AND deptno = (SELECT deptno FROM emp WHERE ename = 'TURNER');

-- Q4
SELECT ename, hiredate
FROM emp
WHERE hiredate > DATE '1980-12-31'
  AND hiredate < (SELECT hiredate FROM emp WHERE ename = 'KING');

-- Q5
SELECT ename, comm
FROM emp
WHERE NVL(comm, -1) = (SELECT NVL(comm, -1) FROM emp WHERE ename = 'SMITH');

-- Q6
SELECT ename, job, deptno
FROM emp
WHERE job = 'CLERK'
  AND deptno = (SELECT deptno FROM emp WHERE ename = 'TURNER');

-- Q7
SELECT ename, sal
FROM emp
WHERE sal < (SELECT sal FROM emp WHERE ename = 'SMITH');

-- Q8
SELECT ename
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'SMITH');

-- Q9
SELECT ename
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'ADAMS');

-- Q10
SELECT sal
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'MILLER');
