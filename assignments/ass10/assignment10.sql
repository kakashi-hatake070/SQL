-- Assignment 10: Ranking-style subqueries (nth salary/hiredate)
SELECT MIN(sal) AS second_min_salary
FROM emp
WHERE sal > (SELECT MIN(sal) FROM emp);

SELECT empno
FROM emp
WHERE sal = (
  SELECT MAX(sal)
  FROM emp
  WHERE sal < (SELECT MAX(sal) FROM emp)
);

SELECT *
FROM emp
WHERE hiredate = (
  SELECT MIN(hiredate)
  FROM emp
  WHERE hiredate > (SELECT MIN(hiredate) FROM emp)
);

SELECT ename
FROM emp
WHERE hiredate = (
  SELECT MAX(hiredate)
  FROM emp
  WHERE hiredate < (SELECT MAX(hiredate) FROM emp)
);

