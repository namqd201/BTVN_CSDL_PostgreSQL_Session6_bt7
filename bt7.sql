/*
Cấu trúc các bảng:
departments (dept_id, dept_name)
employees (emp_id, emp_name, dept_id, salary, hire_date)
projects (project_id, project_name, dept_id)
*/

-- =================================================================
-- PHẦN 1: ALIAS & AGGREGATE FUNCTIONS
-- =================================================================

-- 1. ALIAS: Hiển thị Tên nhân viên, Phòng ban, Lương (employees as e, departments as d)
SELECT
    e.emp_name AS "Tên nhân viên",
    d.dept_name AS "Phòng ban",
    e.salary AS "Lương"
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id;

-- 2. Aggregate Functions: Tính tổng hợp toàn công ty
SELECT
    SUM(salary) AS "Tổng quỹ lương toàn công ty",
    AVG(salary) AS "Mức lương trung bình",
    MAX(salary) AS "Lương cao nhất",
    MIN(salary) AS "Lương thấp nhất",
    COUNT(emp_id) AS "Số nhân viên"
FROM
    employees;


-- =================================================================
-- PHẦN 2: GROUP BY / HAVING & JOINS
-- =================================================================

-- 3. Tính lương trung bình của từng phòng ban
-- a. Hiển thị department_name, avg_salary (GROUP BY + ALIAS)
SELECT
    d.dept_name AS department_name,
    AVG(e.salary) AS avg_salary
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id
GROUP BY
    d.dept_name
ORDER BY
    avg_salary DESC;

-- b. Chỉ hiển thị phòng ban có lương trung bình > 15.000.000 (HAVING)
-- (Đáp ứng yêu cầu 3 trong cả hai đề bài)
SELECT
    d.dept_name,
    AVG(e.salary) AS avg_salary
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id
GROUP BY
    d.dept_name
HAVING
    AVG(e.salary) > 15000000.00; -- Hoặc > 10000000.00 tùy theo yêu cầu cụ thể


-- 4. JOIN: Liệt kê danh sách dự án (project) cùng với phòng ban phụ trách và nhân viên thuộc phòng ban đó
SELECT
    p.project_name AS "Tên dự án",
    d.dept_name AS "Phòng ban phụ trách",
    e.emp_name AS "Nhân viên thuộc phòng"
FROM
    projects p
INNER JOIN
    departments d ON p.dept_id = d.dept_id
LEFT JOIN -- Dùng LEFT JOIN để liệt kê cả dự án/phòng ban chưa có nhân viên
    employees e ON d.dept_id = e.dept_id
ORDER BY
    p.project_name, e.emp_name;


-- 5. JOIN: Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE IS NULL)
SELECT
    d.dept_name
FROM
    departments d
LEFT JOIN
    employees e ON d.dept_id = e.dept_id
WHERE
    e.emp_id IS NULL;


-- =================================================================
-- PHẦN 3: SUBQUERIES
-- =================================================================

-- 6. Tìm nhân viên có lương cao nhất trong mỗi phòng ban
SELECT
    e.emp_name,
    d.dept_name,
    e.salary
FROM
    employees e
INNER JOIN
    departments d ON e.dept_id = d.dept_id
WHERE
    (e.dept_id, e.salary) IN (
        -- Subquery: Tìm mức lương cao nhất cho mỗi dept_id
        SELECT
            dept_id,
            MAX(salary)
        FROM
            employees
        GROUP BY
            dept_id
    )
ORDER BY
    e.salary DESC;


-- =================================================================
-- PHẦN 4: UNION và INTERSECT
-- =================================================================

-- 7. UNION: Liệt kê danh sách TẤT CẢ các phòng ban có nhân viên HOẶC có dự án
SELECT
    dept_name
FROM
    departments d
WHERE
    d.dept_id IN (SELECT DISTINCT dept_id FROM employees)
UNION
SELECT
    dept_name
FROM
    departments d
WHERE
    d.dept_id IN (SELECT DISTINCT dept_id FROM projects);


-- 8. INTERSECT: Liệt kê các phòng ban VỪA có nhân viên VỪA có dự án
SELECT
    dept_name
FROM
    departments d
WHERE
    d.dept_id IN (SELECT DISTINCT dept_id FROM employees)
INTERSECT
SELECT
    dept_name
FROM
    departments d
WHERE
    d.dept_id IN (SELECT DISTINCT dept_id FROM projects);