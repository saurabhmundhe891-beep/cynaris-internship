SELECT * from da_healthcare_appointments;

-- Above-average waiting time
SELECT
     appointment_id,
     department,
     wait_time_mins
 from da_healthcare_appointments
 WHERE wait_time_mins > 
(                SELECT  avg(wait_time_mins) 
         from da_healthcare_appointments
);
 
 
--  Find appointments where the waiting time is higher than the average waiting time of that particular department.
SELECT
    appointment_id,
    department,
    wait_time_mins
FROM da_healthcare_appointments a
WHERE wait_time_mins > (
    SELECT AVG(wait_time_mins)
    FROM da_healthcare_appointments
    WHERE department = a.department
);

-- Find appointments where waiting time is above the overall average.
WITH avg_wait AS (
    SELECT AVG(wait_time_mins) AS average_wait
    FROM da_healthcare_appointments
)

SELECT
    appointment_id,
    department,
    wait_time_mins
FROM da_healthcare_appointments
WHERE wait_time_mins > (
    SELECT average_wait
    FROM avg_wait
);

-- Find departments whose average waiting time is higher than the overall average waiting time.
WITH department_wait AS (
    SELECT
        department,
        AVG(wait_time_mins) AS avg_wait
    FROM da_healthcare_appointments
    GROUP BY department
),

overall_wait AS (
    SELECT AVG(wait_time_mins) AS total_avg_wait
    FROM da_healthcare_appointments
)

SELECT
    department,
    avg_wait
FROM department_wait
WHERE avg_wait > (
    SELECT total_avg_wait
    FROM overall_wait
);

