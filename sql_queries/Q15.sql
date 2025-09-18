-- Detect billing outliers (patients with > 3*std deviation)

select Patient_ID, round(Bill, 0) as bill
from hospital.patients
where bill > 
			(select round(avg(Bill), 0) + stddev(Bill) from hospital.patients);