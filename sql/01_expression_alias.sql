-- ==============================================
-- Assignment: Expressions and Aliases (Corrected)
-- ==============================================

-- Q1. Display name of employee with annual salary.
SELECT ename, sal * 12 AS annual_salary
FROM emp;

-- Q2. Display ename, job, and half-term salary (6 months salary).
SELECT ename, job, sal * 6 AS half_term_salary
FROM emp;

-- Q3. Display all employee details with annual bonus of 2000.
SELECT e.*, (sal * 12) + 2000 AS annual_salary_with_bonus
FROM emp e;

-- Q4. Display name, salary, and salary with 10% hike.
SELECT ename, sal, sal + (sal * 0.10) AS salary_with_10_percent_hike
FROM emp;

-- Q5. Display name and salary after 25% deduction.
SELECT ename, sal, sal - (sal * 0.25) AS salary_after_25_percent_deduction
FROM emp;

-- Q6. Display name and salary with monthly hike of 50.
SELECT ename, sal, sal + 50 AS salary_with_monthly_hike
FROM emp;

-- Q7. Display name and annual salary after 10% deduction.
SELECT ename, sal * 12 AS annual_salary, (sal * 12) * 0.90 AS annual_after_10_percent_deduction
FROM emp;

-- Q8. Display total salary per employee (SAL + COMM).
SELECT ename, sal, comm, sal + NVL(comm, 0) AS total_salary
FROM emp;

-- Q9. Display all employee details with annual salary.
SELECT e.*, sal * 12 AS annual_salary
FROM emp e;

-- Q10. Display name and designation with salary after penalty of 100.
SELECT ename, job, sal, sal - 100 AS salary_after_penalty
FROM emp;
