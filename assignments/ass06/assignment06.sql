-- Assignment 6 (10 Questions): GROUP BY + HAVING

-- Q1
SELECT deptno, COUNT(*) AS clerk_count
FROM emp
WHERE job = 'CLERK'
GROUP BY deptno
HAVING COUNT(*) >= 2;

-- Q2
SELECT deptno, COUNT(*) AS emp_count, SUM(sal) AS total_salary
FROM emp
GROUP BY deptno
HAVING COUNT(*) >= 4;

-- Q3
SELECT job, COUNT(*) AS count_emp, SUM(sal) AS total_sal
FROM emp
WHERE sal > 1200
GROUP BY job
HAVING SUM(sal) > 3800;

-- Q4
SELECT job, MAX(sal) AS maximum_sal
FROM emp
GROUP BY job
HAVING MAX(sal) > 2600;

-- Q5
SELECT deptno, COUNT(*) AS manager_count
FROM emp
WHERE job = 'MANAGER'
GROUP BY deptno
HAVING COUNT(*) = 2;

-- Q6
SELECT sal, COUNT(*) AS sal_frequency
FROM emp
GROUP BY sal
HAVING COUNT(*) > 1;

-- Q7
SELECT hiredate, COUNT(*) AS hiredate_frequency
FROM emp
GROUP BY hiredate
HAVING COUNT(*) > 1;

-- Q8
SELECT deptno, AVG(sal) AS avg_sal
FROM emp
GROUP BY deptno
HAVING AVG(sal) < 3000;

-- Q9
SELECT deptno
FROM emp
WHERE ename LIKE '%A%'
   OR ename LIKE '%S%'
GROUP BY deptno
HAVING COUNT(*) >= 3;

-- Q10
SELECT job, MIN(sal) AS min_sal, MAX(sal) AS max_sal
FROM emp
GROUP BY job
HAVING MIN(sal) > 1000
   AND MAX(sal) < 5000;
