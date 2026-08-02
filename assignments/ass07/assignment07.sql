-- Assignment 7 (10 Questions): Subqueries on EMP - Part 1

-- Q1
SELECT ename, sal
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE ename = 'ADAMS');

-- Q2
SELECT ename, sal
FROM emp
WHERE sal < (SELECT sal FROM emp WHERE ename = 'KING');

-- Q3
SELECT ename, deptno
FROM emp
WHERE deptno = (SELECT deptno FROM emp WHERE ename = 'JONES');

-- Q4
SELECT ename, job
FROM emp
WHERE job = (SELECT job FROM emp WHERE ename = 'JAMES');

-- Q5
SELECT ename, sal
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE ename = 'WARD');

-- Q6
SELECT ename, hiredate
FROM emp
WHERE hiredate > (SELECT hiredate FROM emp WHERE ename = 'SCOTT');

-- Q7
SELECT ename, hiredate
FROM emp
WHERE hiredate < (SELECT hiredate FROM emp WHERE ename = 'KING');

-- Q8
SELECT ename, sal, empno
FROM emp
WHERE sal < (SELECT sal FROM emp WHERE empno = 7839);

-- Q9
SELECT *
FROM emp
WHERE hiredate > (SELECT hiredate FROM emp WHERE ename = 'MILLER');

-- Q10
SELECT empno, ename, sal
FROM emp
WHERE sal > (SELECT sal FROM emp WHERE ename = 'ALLEN');
