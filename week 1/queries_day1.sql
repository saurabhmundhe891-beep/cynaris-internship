
SELECT * from da 
limit 15;

-- 1. Select specific columns
select 
	appointment_id,
    patient_id,
    specialty,
    department
  from da;
  
 -- 2. WHERE: Find Cardiology appointments
SELECT  * 
from da
where specialty='Cardiology';

-- 3. AND: Find appointments with long waiting time

SELECT
    appointment_id,
    specialty,
    wait_time_mins,
    no_show
FROM da
WHERE wait_time_mins > 30
AND no_show = 0;


-- 4. OR: Find appointments in Emergency or OPD
SELECT
    appointment_id,
    department,
    specialty
FROM da
WHERE department = 'Emergency'
OR department = 'OPD';

-- 5. NOT: Find appointments that were not no-shows
SELECT
    appointment_id,
    patient_id,
    no_show
FROM da
WHERE NOT no_show = 1;

-- 6. a speciality starting from "c"
select 
	patient_id,
    appointment_id,
    doctor_id
from da
where  specialty like 'c%';

-- 7. IN: Find appointments from selected specialties
SELECT
    appointment_id,
    specialty,
    department
FROM da
WHERE specialty IN ('ENT', 'Dermatology', 'Pediatrics');


-- 8. BETWEEN: Find appointments with waiting time
-- between 30 and 60 minutes
SELECT
    appointment_id,
    specialty,
    wait_time_mins
FROM da
WHERE wait_time_mins BETWEEN 30 AND 60;



-- 9. IS NULL: Find appointments with missing insurance information
SELECT *
FROM da
WHERE insurance_type IS NULL;


-- 10. ORDER BY and LIMIT: Find the 10 longest waiting times
SELECT
    appointment_id,
    specialty,
    wait_time_mins
FROM da
ORDER BY wait_time_mins DESC
LIMIT 10;


SELECT
    specialty,
    COUNT(*) AS total_appointments,
    AVG(wait_time_mins) AS avg_wait_time
FROM da
GROUP BY specialty;









