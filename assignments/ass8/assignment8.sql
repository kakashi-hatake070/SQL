-- Assignment 8: Subqueries on EMP (part 2)
SELECT ename, hiredate
FROM emp
WHERE hiredate > (SELECT hiredate FROM emp WHERE ename = 'SCOTT');

SELECT *
FROM emp
WHERE hiredate > (SELECT hiredate FROM emp WHERE ename = 'MILLER');

SELECT ename, sal
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE ename = 'ALLEN');

SELECT ename
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'SMITH');

