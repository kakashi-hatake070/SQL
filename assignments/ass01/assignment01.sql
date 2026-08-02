-- Assignment 1 (10 Questions): Expression & Alias

-- Q1
SELECT ename, sal * 12 AS annual_salary
FROM emp;

-- Q2
SELECT ename, job, sal * 6 AS half_term_salary
FROM emp;

-- Q3
SELECT e.*, (sal * 12) + 2000 AS annual_salary_with_bonus
FROM emp e;

-- Q4
SELECT ename, sal, sal + (sal * 0.10) AS salary_with_hike_10
FROM emp;

-- Q5
SELECT ename, sal, sal - (sal * 0.25) AS salary_after_25_deduction
FROM emp;

-- Q6
SELECT ename, sal, sal + 50 AS salary_with_monthly_hike
FROM emp;

-- Q7
SELECT ename, sal * 12 AS annual_salary, (sal * 12) * 0.90 AS annual_after_10_deduction
FROM emp;

-- Q8
SELECT ename, sal, comm, sal + NVL(comm, 0) AS total_salary
FROM emp;

-- Q9
SELECT e.*, sal * 12 AS annual_salary
FROM emp e;

-- Q10
SELECT ename, job, sal, sal - 100 AS salary_after_penalty
FROM emp;
