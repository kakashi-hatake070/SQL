-- Assignment 9 (10 Questions): EMP + DEPT Subqueries

-- Q1
SELECT d.dname
FROM dept d
WHERE d.deptno = (SELECT e.deptno FROM emp e WHERE e.ename = 'SMITH');

-- Q2
SELECT d.dname, d.loc
FROM dept d
WHERE d.deptno = (SELECT e.deptno FROM emp e WHERE e.ename = 'KING');

-- Q3
SELECT d.loc
FROM dept d
WHERE d.deptno = (SELECT e.deptno FROM emp e WHERE e.empno = 7902);

-- Q4
SELECT DISTINCT d.dname, d.loc
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.ename LIKE '%R%';

-- Q5
SELECT d.dname
FROM dept d
WHERE d.deptno = (SELECT e.deptno FROM emp e WHERE e.job = 'PRESIDENT');

-- Q6
SELECT e.ename
FROM emp e
WHERE e.deptno = (SELECT d.deptno FROM dept d WHERE d.dname = 'ACCOUNTING');

-- Q7
SELECT e.ename
FROM emp e
WHERE e.deptno = (SELECT d.deptno FROM dept d WHERE d.loc = 'CHICAGO');

-- Q8
SELECT *
FROM emp
WHERE job = 'MANAGER'
  AND deptno = (SELECT deptno FROM dept WHERE loc = 'CHICAGO');

-- Q9
SELECT DISTINCT d.dname
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (SELECT MAX(sal) FROM emp)
);

-- Q10
SELECT DISTINCT d.loc
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.hiredate = (SELECT MIN(hiredate) FROM emp);
