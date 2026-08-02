-- Assignment 10 (10 Questions): Ranking + Manager Chain

-- Q1
SELECT MIN(sal) AS second_min_salary
FROM emp
WHERE sal > (SELECT MIN(sal) FROM emp);

-- Q2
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

-- Q3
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

-- Q4
SELECT empno
FROM emp
WHERE sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (SELECT MAX(sal) FROM emp)
);

-- Q5
SELECT *
FROM emp
WHERE hiredate = (
  SELECT MIN(hiredate)
  FROM emp
  WHERE hiredate > (SELECT MIN(hiredate) FROM emp)
);

-- Q6
SELECT ename
FROM emp
WHERE hiredate = (
  SELECT MAX(hiredate)
  FROM emp
  WHERE hiredate < (SELECT MAX(hiredate) FROM emp)
);

-- Q7
SELECT ename
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'BLAKE');

-- Q8
SELECT *
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'KING');

-- Q9
SELECT *
FROM emp
WHERE empno = (SELECT mgr FROM emp WHERE ename = 'JONES');

-- Q10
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
