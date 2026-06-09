CREATE DATABASE healthcare_project;
GO
USE healthcare_project;
GO
DROP TABLE IF EXISTS healthcare_operations;
GO
CREATE TABLE healthcare_operations (
    patient_id INT,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    department VARCHAR(50),
    doctor_name VARCHAR(100),
    admission_type VARCHAR(50),
    admission_date DATE,
    discharge_date DATE,
    length_of_stay INT,
    treatment_cost DECIMAL(10,2),
    insurance_covered DECIMAL(10,2),
    patient_paid DECIMAL(10,2),
    patient_satisfaction INT,
    readmission_status VARCHAR(20)
);
GO
SELECT *
FROM healthcare_operations;
INSERT INTO healthcare_operations VALUES
(1,'John Smith',45,'Male','Cardiology','Dr. Brown','Emergency','2024-01-05','2024-01-12',7,12000,8000,4000,8,'No'),
(2,'Mary Jones',32,'Female','Orthopedics','Dr. Wilson','Planned','2024-01-10','2024-01-14',4,7000,5000,2000,9,'No'),
(3,'David Lee',67,'Male','Neurology','Dr. Adams','Emergency','2024-02-01','2024-02-12',11,18000,12000,6000,6,'Yes'),
(4,'Sarah Kim',25,'Female','General Medicine','Dr. Taylor','Walk-in','2024-02-07','2024-02-09',2,3000,2000,1000,7,'No'),
(5,'Robert Green',72,'Male','Cardiology','Dr. Brown','Emergency','2024-03-03','2024-03-15',12,22000,15000,7000,5,'Yes');
GO
SELECT *
FROM healthcare_operations;
SELECT 
    department,
    COUNT(*) AS total_patients,
    SUM(treatment_cost) AS total_revenue,
    AVG(treatment_cost) AS average_cost
FROM healthcare_operations
GROUP BY department
ORDER BY total_revenue DESC;
SELECT
    patient_name,
    age,
    CASE
        WHEN age < 18 THEN 'Child'
        WHEN age BETWEEN 18 AND 40 THEN 'Young Adult'
        WHEN age BETWEEN 41 AND 60 THEN 'Middle Age'
        ELSE 'Senior Citizen'
    END AS age_group
FROM healthcare_operations;

SELECT 
    patient_name,
    treatment_cost,
    patient_paid,
    ROUND((patient_paid / treatment_cost) * 100, 2) AS patient_payment_percentage
FROM healthcare_operations;

SELECT 
    patient_name,
    treatment_cost,
    CASE
        WHEN treatment_cost < 5000 THEN 'Low Cost'
        WHEN treatment_cost BETWEEN 5000 AND 15000 THEN 'Medium Cost'
        ELSE 'High Cost'
    END AS cost_category
FROM healthcare_operations;

SELECT 
    patient_name,
    length_of_stay,
    readmission_status,
    CASE
        WHEN readmission_status = 'Yes' AND length_of_stay > 7 THEN 'High Risk'
        WHEN readmission_status = 'Yes' THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS readmission_risk
FROM healthcare_operations;

SELECT 
    COUNT(*) AS total_patients,
    SUM(treatment_cost) AS total_revenue,
    AVG(treatment_cost) AS average_treatment_cost,
    AVG(length_of_stay) AS average_length_of_stay
FROM healthcare_operations;
SELECT
    department,
    COUNT(*) AS total_patients,
    SUM(treatment_cost) AS total_revenue,
    AVG(treatment_cost) AS average_cost
FROM healthcare_operations
GROUP BY department
ORDER BY total_revenue DESC;
SELECT
    patient_name,
    age,
    CASE
        WHEN age < 18 THEN 'Child'
        WHEN age BETWEEN 18 AND 40 THEN 'Young Adult'
        WHEN age BETWEEN 41 AND 60 THEN 'Middle Age'
        ELSE 'Senior Citizen'
    END AS age_group
FROM healthcare_operations;
SELECT 
    patient_name,
    treatment_cost,
    patient_paid,
    ROUND((patient_paid / treatment_cost) * 100, 2) AS payment_percentage
FROM healthcare_operations;