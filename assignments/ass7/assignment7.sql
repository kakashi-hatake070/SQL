-- Assignment 7: Subqueries on EMP (part 1)
SELECT ename, sal
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE ename = 'ADAMS');

SELECT ename, sal
FROM emp
WHERE sal < (SELECT sal FROM emp WHERE ename = 'KING');

SELECT ename, deptno
FROM emp
WHERE deptno = (SELECT deptno FROM emp WHERE ename = 'JONES');

SELECT ename, job
FROM emp
WHERE job = (SELECT job FROM emp WHERE ename = 'JAMES');

