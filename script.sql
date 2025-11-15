SELECT e.id, e.first_name, e.last_name
FROM employee AS e
JOIN team as t ON e.id = t.employee_id
WHERE e.team_id IS NULL;

SELECT e.id, e.first_name, e.last_name
FROM employee  AS e
JOIN leave AS  l ON l.employee_id = e.id
WHERE l.id IS NULL;

SELECT 
    l.id AS,
    l.start_date,
    l.end_date,
    e.first_name,
    e.last_name,
    t.name 
FROM leave AS l
JOIN employee AS  e ON e.id = l.employee_id
JOIN team AS t ON t.id = e.team_id;

SELECT 
    e.contract_type,
    COUNT(e.id) AS employee_count
FROM employee
GROUP BY e.contract_type;

SELECT COUNT(DISTINCT e.id) AS employees_on_leave_today
FROM employee e
JOIN leave AS l ON l.employee_id = e.id
WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date;

SELECT 
    e.id,
    e.first_name,
    e.last_name,
    t.name AS team_name
FROM employee e
JOIN leave AS l ON l.employee_id = e.id
JOIN team AS t ON t.id = e.team_id
WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date;
