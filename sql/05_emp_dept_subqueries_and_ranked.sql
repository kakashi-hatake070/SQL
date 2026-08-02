-- ======================================================
-- Assignment: EMP + DEPT Subqueries and Nth Salary Tasks
-- ======================================================

-- Q1. Department name of SMITH.
SELECT d.dname
FROM dept d
WHERE d.deptno = (
  SELECT e.deptno
  FROM emp e
  WHERE e.ename = 'SMITH'
);

-- Q2. Department name and location of KING.
SELECT d.dname, d.loc
FROM dept d
WHERE d.deptno = (
  SELECT e.deptno
  FROM emp e
  WHERE e.ename = 'KING'
);

-- Q3. Location of employee 7902.
SELECT d.loc
FROM dept d
WHERE d.deptno = (
  SELECT e.deptno
  FROM emp e
  WHERE e.empno = 7902
);

-- Q4. Department names where any employee name contains R.
SELECT DISTINCT d.dname, d.loc
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.ename LIKE '%R%';

-- Q5. Department name of PRESIDENT.
SELECT d.dname
FROM dept d
WHERE d.deptno = (
  SELECT e.deptno
  FROM emp e
  WHERE e.job = 'PRESIDENT'
);

-- Q6. Employee names from ACCOUNTING department.
SELECT e.ename
FROM emp e
WHERE e.deptno = (
  SELECT d.deptno
  FROM dept d
  WHERE d.dname = 'ACCOUNTING'
);

-- Q7. Employee names from CHICAGO location.
SELECT e.ename
FROM emp e
WHERE e.deptno = (
  SELECT d.deptno
  FROM dept d
  WHERE d.loc = 'CHICAGO'
);

-- Q8. Managers working in CHICAGO.
SELECT *
FROM emp
WHERE job = 'MANAGER'
  AND deptno = (
    SELECT deptno
    FROM dept
    WHERE loc = 'CHICAGO'
  );

-- Q9. Second minimum salary.
SELECT MIN(sal) AS second_min_salary
FROM emp
WHERE sal > (SELECT MIN(sal) FROM emp);

-- Q10. Fifth maximum salary.
SELECT MAX(sal) AS fifth_max_salary
FROM emp
WHERE sal < (
  SELECT MAX(sal) FROM emp
  WHERE sal < (
    SELECT MAX(sal) FROM emp
    WHERE sal < (
      SELECT MAX(sal) FROM emp
      WHERE sal < (
        SELECT MAX(sal) FROM emp
      )
    )
  )
);

-- Q11. Name of employee earning 3rd maximum salary.
SELECT ename
FROM emp
WHERE sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (
    SELECT MAX(sal)
    FROM emp
    WHERE sal < (SELECT MAX(sal) FROM emp)
  )
);

-- Q12. Empno of employee earning 2nd maximum salary.
SELECT empno
FROM emp
WHERE sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (SELECT MAX(sal) FROM emp)
);

-- Q13. Department name of employee getting 4th maximum salary.
SELECT DISTINCT d.dname
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (
    SELECT MAX(sal)
    FROM emp
    WHERE sal < (
      SELECT MAX(sal)
      FROM emp
      WHERE sal < (SELECT MAX(sal) FROM emp)
    )
  )
);

-- Q14. Details of employee hired second.
SELECT *
FROM emp
WHERE hiredate = (
  SELECT MIN(hiredate)
  FROM emp
  WHERE hiredate > (SELECT MIN(hiredate) FROM emp)
);

-- Q15. Name of employee hired immediately before the last employee.
SELECT ename
FROM emp
WHERE hiredate = (
  SELECT MAX(hiredate)
  FROM emp
  WHERE hiredate < (SELECT MAX(hiredate) FROM emp)
);

-- Q16. Location of the employee hired first.
SELECT DISTINCT d.loc
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.hiredate = (SELECT MIN(hiredate) FROM emp);

-- Q17. Details of employee earning 7th minimum salary.
SELECT *
FROM emp
WHERE sal = (
  SELECT MIN(sal)
  FROM emp
  WHERE sal > (
    SELECT MIN(sal)
    FROM emp
    WHERE sal > (
      SELECT MIN(sal)
      FROM emp
      WHERE sal > (
        SELECT MIN(sal)
        FROM emp
        WHERE sal > (
          SELECT MIN(sal)
          FROM emp
          WHERE sal > (
            SELECT MIN(sal)
            FROM emp
            WHERE sal > (SELECT MIN(sal) FROM emp)
          )
        )
      )
    )
  )
);

-- Q18. Department name of employee getting 2nd maximum salary.
SELECT DISTINCT d.dname
FROM dept d
JOIN emp e ON e.deptno = d.deptno
WHERE e.sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (SELECT MAX(sal) FROM emp)
);

-- Q19. Location of manager of SMITH.
SELECT loc
FROM dept
WHERE deptno = (
  SELECT deptno
  FROM emp
  WHERE empno = (
    SELECT mgr
    FROM emp
    WHERE ename = 'SMITH'
  )
);

-- Q20. Manager row of KING.
SELECT *
FROM emp
WHERE empno = (
  SELECT mgr
  FROM emp
  WHERE ename = 'KING'
);

-- Q21. Manager row of JONES.
SELECT *
FROM emp
WHERE empno = (
  SELECT mgr
  FROM emp
  WHERE ename = 'JONES'
);
