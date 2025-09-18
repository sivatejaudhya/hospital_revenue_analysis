-- Rank hospitals by average billing per patient

select distinct Hospital, 
	   round(avg(Bill), 0) as avg_bill,
       rank() over (order by avg(Bill) desc) as hospital_rank
from hospital.patients
group by Hospital;