/*employes sans equipe*/
SELECT id, first_name, last_name FROM employee WHERE team_id IS NULL;
/*employes qui n'ont jamais pris de conge*/
SELECT e.id, e.first_name, e.last_name FROM employee e LEFT JOIN leave l ON e.id = l.employee_id WHERE l.id IS NULL;
/*conges avec informations employe et equipe*/
SELECT l.id AS leave_id,l.start_date,l.end_date,e.first_name,e.last_name,t.name AS team_name FROM leave l JOIN employee e ON l.employee_id = e.id LEFT JOIN team t ON e.team_id = t.id;
/*nombre d'employe par type de contract*/
SELECT contract_type,COUNT(*) AS employee_count FROM employee GROUP BY contract_type;
/*nombre d'employes en conge aujourd'hui*/
SELECT COUNT(DISTINCT e.id) AS employees_on_leave FROM employee e JOIN leave l ON e.id = l.employee_id WHERE CURDATE() BETWEEN l.start_date AND l.end_date;
/*employes en conge aujourd'hui avec leur equipe*/
SELECT e.id,e.first_name,e.last_name,t.name AS team_name FROM employee e JOIN leave l ON e.id = l.employee_id LEFT JOIN team t ON e.team_id = t.id WHERE CURDATE() BETWEEN l.start_date AND l.end_date;