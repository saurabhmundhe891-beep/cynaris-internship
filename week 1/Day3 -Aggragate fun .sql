    select* from da_healthcare_appointments;

SELECT * FROM sunrise_patient_satisfaction;

select * from sunrise_resource_utilisation;


--  total no of appointment
SELECT 
	department,
    count(appointment_id) as total_appointment
   FROM da_healthcare_appointments
   GROUP BY department;
   
 
 -- count patient id 
 SELECT  
 department,
 sum(wait_time_mins) AS TOTAL_waiting_time
 from da_healthcare_appointments
 GROUP BY  department;
 
 -- Find the average waiting time for each department.
 select 
 department,
 avg(wait_time_mins) as avg_waiting_time
 from da_healthcare_appointments
 group by department;
 
 -- Find the maximum waiting time in each department.
 select 
 department,
 max(wait_time_mins) as max_waiting_time
 from da_healthcare_appointments
 GROUP by department;
 
 -- minium waiting time 
 select 
 department,
 min(wait_time_mins) as min_waiting_time
 from da_healthcare_appointments
 GROUP by department;
 
 -- Count how many appointments are marked as no-shows in each department.
 select 
 		department,
        COUNT(*) as total_no_show
        from da_healthcare_appointments
        where no_show=1
        GROUP by department;
        
        
  -- Find departments with more than 100 appointments.
  select 
  department,
  COUNT(*) as total_appointment
  from da_healthcare_appointments
  GROUP by department
  HAVING total_appointment > 100;
  
  
--   Calculate total appointments across all departments
select 
department,
COUNT(*) as total_department,
sum(count(*)) over( partition by department ) as  totaal_appint_Accors_depa
from da_healthcare_appointments
GROUP by department;