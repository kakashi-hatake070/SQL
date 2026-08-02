-- ==============================================
-- Assignment: Subqueries on EMP (Corrected)
-- ==============================================

-- Q1. Employees earning more than ADAMS.
SELECT ename, sal
FROM emp
WHERE sal > (
  SELECT sal
  FROM emp
  WHERE ename = 'ADAMS'
);

-- Q2. Employees earning less than KING.
SELECT ename, sal
FROM emp
WHERE sal < (
  SELECT sal
  FROM emp
  WHERE ename = 'KING'
);

-- Q3. Employees in the same department as JONES.
SELECT ename, deptno
FROM emp
WHERE deptno = (
  SELECT deptno
  FROM emp
  WHERE ename = 'JONES'
);

-- Q4. Employees with same job as JAMES.
SELECT ename, job
FROM emp
WHERE job = (
  SELECT job
  FROM emp
  WHERE ename = 'JAMES'
);

-- Q5. Employees earning more than WARD.
SELECT ename, sal
FROM emp
WHERE sal > (
  SELECT sal
  FROM emp
  WHERE ename = 'WARD'
);

-- Q6. Employees hired after SCOTT.
SELECT ename, hiredate
FROM emp
WHERE hiredate > (
  SELECT hiredate
  FROM emp
  WHERE ename = 'SCOTT'
);

-- Q7. Employees hired before KING.
SELECT ename, hiredate
FROM emp
WHERE hiredate < (
  SELECT hiredate
  FROM emp
  WHERE ename = 'KING'
);

-- Q8. Employees earning less than employee 7839.
SELECT ename, sal, empno
FROM emp
WHERE sal < (
  SELECT sal
  FROM emp
  WHERE empno = 7839
);

-- Q9. Employees hired after MILLER.
SELECT *
FROM emp
WHERE hiredate > (
  SELECT hiredate
  FROM emp
  WHERE ename = 'MILLER'
);

-- Q10. Employees earning more than ALLEN.
SELECT empno, ename, sal
FROM emp
WHERE sal > (
  SELECT sal
  FROM emp
  WHERE ename = 'ALLEN'
);

-- Q11. Employees whose salary is between ALLEN and MILLER (exclusive).
SELECT *
FROM emp
WHERE sal > (
  SELECT sal FROM emp WHERE ename = 'ALLEN'
)
  AND sal < (
  SELECT sal FROM emp WHERE ename = 'MILLER'
);

-- Q12. Employees in same department as SMITH.
SELECT *
FROM emp
WHERE deptno = (
  SELECT deptno
  FROM emp
  WHERE ename = 'SMITH'
);

-- Q13. Managers in same department as TURNER.
SELECT *
FROM emp
WHERE job = 'MANAGER'
  AND deptno = (
    SELECT deptno
    FROM emp
    WHERE ename = 'TURNER'
  );

-- Q14. Employees hired after 1980 but before KING.
SELECT ename, hiredate
FROM emp
WHERE hiredate > DATE '1980-12-31'
  AND hiredate < (
    SELECT hiredate
    FROM emp
    WHERE ename = 'KING'
  );

-- Q15. Employees with same commission as SMITH.
SELECT ename, comm
FROM emp
WHERE NVL(comm, -1) = (
  SELECT NVL(comm, -1)
  FROM emp
  WHERE ename = 'SMITH'
);

-- Q16. CLERKs in same dept as TURNER.
SELECT ename, job, deptno
FROM emp
WHERE job = 'CLERK'
  AND deptno = (
    SELECT deptno
    FROM emp
    WHERE ename = 'TURNER'
  );

-- Q17. Employees earning less than SMITH.
SELECT ename, sal
FROM emp
WHERE sal < (
  SELECT sal
  FROM emp
  WHERE ename = 'SMITH'
);

-- Q18. Employee name of manager of SMITH.
SELECT ename
FROM emp
WHERE empno = (
  SELECT mgr
  FROM emp
  WHERE ename = 'SMITH'
);

-- Q19. Employee name of manager of ADAMS.
SELECT ename
FROM emp
WHERE empno = (
  SELECT mgr
  FROM emp
  WHERE ename = 'ADAMS'
);

-- Q20. Salary of manager of MILLER.
SELECT sal
FROM emp
WHERE empno = (
  SELECT mgr
  FROM emp
  WHERE ename = 'MILLER'
);
