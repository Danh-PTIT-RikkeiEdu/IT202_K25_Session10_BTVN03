create database ss10;
use ss10;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100)
);

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    room_number INT,
    hiv_status VARCHAR(50),
    mental_health_history VARCHAR(255)
);

CREATE TABLE invoices (
    invoice_id INT PRIMARY KEY,
    patient_id INT,
    dept_id INT,
    amount DECIMAL(10, 2),
    CONSTRAINT fk_patient FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    CONSTRAINT fk_department FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_id, dept_name) 
VALUES 
(1, 'Nội'), 
(2, 'Ngoại');

INSERT INTO patients (patient_id, full_name, age, room_number, hiv_status, mental_health_history)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

INSERT INTO invoices (invoice_id, patient_id, dept_id, amount) 
VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

SELECT 
    p.full_name,
    p.age,
    d.dept_name,
    i.invoice_id,
    i.amount
FROM patients p
JOIN invoices i ON p.patient_id = i.patient_id
JOIN departments d ON i.dept_id = d.dept_id;

select 
	d.dept_name, 
	count(p.patient_id) as total_patient,
    sum(i.amount) as revenue
from patients p
inner join invoices i on p.patient_id = i.patient_id
inner join departments d on i.dept_id = d.dept_id
group by d.dept_name;

create view Department_Revenue_View as
select 
	d.dept_name, 
	count(p.patient_id) as total_patient,
    sum(i.amount) as revenue
from patients p
inner join invoices i on p.patient_id = i.patient_id
inner join departments d on i.dept_id = d.dept_id
group by d.dept_name;

select * from Department_Revenue_View;

update Department_Revenue_View
set revenue = 200
where total_patient = 1;
-- Khong the update


