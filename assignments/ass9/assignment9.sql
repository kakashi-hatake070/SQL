-- Assignment 9: EMP + DEPT subqueries
SELECT d.dname
FROM dept d
WHERE d.deptno = (SELECT e.deptno FROM emp e WHERE e.ename = 'SMITH');

SELECT d.dname, d.loc
FROM dept d
WHERE d.deptno = (SELECT e.deptno FROM emp e WHERE e.ename = 'KING');

SELECT e.ename
FROM emp e
WHERE e.deptno = (SELECT d.deptno FROM dept d WHERE d.loc = 'CHICAGO');

SELECT *
FROM emp
WHERE job = 'MANAGER'
  AND deptno = (SELECT deptno FROM dept WHERE loc = 'CHICAGO');

