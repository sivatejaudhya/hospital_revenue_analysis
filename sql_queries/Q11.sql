-- Find doctors with billing above dataset average.

select distinct Doctor,
       round(sum(Bill), 0) as billing from hospital.patients
group by Doctor
having round(sum(Bill), 0) > (select avg(Bill) from hospital.patients);