select * from sunrise_patient_satisfaction;
select * from da_healthcare_appointments;
select * from sunrise_resource_utilisation;

-- Joins

-- inner join
-- finding the hosptal and department in both side 
select 
    s.hospital,
    s.department,
    sn.total_beds
    from sunrise_patient_satisfaction as s
    inner join 
    sunrise_resource_utilisation as sn 
    on s.hospital=sn.hospital
    limit 10;
    
   --Display all hospitals from the patient satisfaction table and their matching resource utilisation details.
   SELECT
   		s.hospital,
        sn.total_beds,
        sn.department,
        sn.icu_beds_total
   from sunrise_patient_satisfaction as s
   left JOIN
   sunrise_resource_utilisation as sn
   on s.hospital = sn.hospital
   limit 10;
   
   
   -- Display all hospitals from the resource utilisation table and their matching patient satisfaction
 SELECT
    sn.hospital,
    sn.department,
    sn.total_beds,
    s.overall_satisfac
FROM sunrise_resource_utilisation sn
RIGHT JOIN sunrise_patient_satisfaction s
ON sn.hospital = s.hospital
LIMIT 10;
        
        
 -- Display all hospitals from both tables, including hospitals that do not have matching records.
 SELECT
    s.hospital,
    s.department,
    sn.total_beds
FROM sunrise_patient_satisfaction s
FULL OUTER JOIN sunrise_resource_utilisation sn
ON s.hospital = sn.hospital
LIMIT 10;

--  finding the duplicates record in joins table
SELECT
    s.hospital,
    COUNT(*) AS total_records
FROM sunrise_patient_satisfaction s
INNER JOIN sunrise_resource_utilisation sn
ON s.hospital = sn.hospital
GROUP BY s.hospital;

-- table alis
SELECT
    s.hospital,
    r.total_beds
FROM sunrise_patient_satisfaction AS s
INNER JOIN sunrise_resource_utilisation AS r
ON s.hospital = r.hospital
LIMIT 10;