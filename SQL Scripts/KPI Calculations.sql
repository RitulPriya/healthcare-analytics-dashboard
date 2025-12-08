##KPI Calculations
Use Hospital_ops_patient_as; ##Database name

##Total Patients 
Select count(patient_id) from patient ; 

##Total Appointments
Select count(appointment_id) from appointments;

##Monthly Admission Trend 
Select sum(Total_appointments), extracted_month from (SELECT count(appointment_id) as Total_appointments,
EXTRACT(YEAR FROM appointment_dt) AS extracted_year,
EXTRACT(MONTH FROM appointment_dt) AS extracted_month
FROM appointments group by 2,3 order by extracted_month,extracted_year)a group by 2;

##Average Length of Stay
Select AVG(DATEDIFF(discharge_dt,appointment_dt)) from appointments where status='Completed';

##Revisited Patient %
Select (Readmitted_Patients*100)/Total_Patients as Revisited_Patients from 
(Select count(distinct patient_id) as Total_Patients, sum(case when visit_count>1 then 1 else 0 end) as Readmitted_Patients 
from 
(SELECT patient_id, COUNT(*) AS visit_count FROM appointments GROUP BY patient_id)a)b;

##Patients Per Department
Select count(patientid), special as Specialisation  from 
(Select a.patient_id as patientid,
b.special,
a.doctor_id 
from appointments a 
left join doctors b
on a.doctor_id=b.doctor_id)c 
group by 2; 

##Unique Patients per Doctor
Select doctor_id,count(patient_id) as no_of_patients , 
concat('Dr. ', first_name,' ', last_name) as full_name, 
special as Specialisation
from 
(Select a.patient_id, 
b.doctor_id, 
b.first_name, 
b.last_name, 
b.special from 
appointments a
left join doctors b
on a.doctor_id=b.doctor_id)c 
group by 1,3,4;
 
##Total Treatment Revenue by Specialisation 
select d.special as Specialisation, sum(b.amount) as total_revenue
from appointments a
left join doctors d
on a.doctor_id =d.doctor_id
left join treatment t
on a.appointment_id= t.appointment_id
left join billing b
on t.treatment_id=b.treatment_id
group by d.special;

##Treatment cost by Treatment Type 
Select t.trmt_type as Treatment_Type, sum(b.amount) as total_revenue from treatment t
left join billing b
on t.treatment_id=b.treatment_id
group by t.trmt_type;

##Average Cost per Patient 
Select sum(amount) as Revenue, a.patient_id from appointments a 
left join treatment t
on a.appointment_id=t.appointment_id
left join billing b 
on t.treatment_id=b.treatment_id
group by 2;

##Appointment Status Breakdown 
Select count(appointment_id), status from appointments group by 2;
SELECT 
    status,COUNT(appointment_id) AS total_appointments,
    ROUND(
        COUNT(appointment_id) * 100.0 / SUM(COUNT(appointment_id)) OVER (), 
        2
    ) AS percentage
FROM appointments
GROUP BY status;

##Average BMI of patient
Select avg(bmi), t.trmt_type as Treatment_Type from patient a
left join appointments b
on a.patient_id=b.patient_id 
left join treatment t
on b.appointment_id=t.appointment_id
WHERE a.bmi IS NOT NULL ## Some value are coming null because we have more patients in patient table than in appointment table 
AND t.trmt_type IS NOT NULL 
group by 2;

##Parent Vs Non Parent
Select count(patient_id), Case when child<>0 then "Parent" else "Non Parent" end as Parent from patient group by 2;

##Smoker Vs Non Smoker 
Select count(patient_id), case when smoker='yes' then "Smoker" else "Non Smoker" end as Smoker from Patient group by 2;

##Patient By Region 
Select count(patient_id), region from patient group by 2;
