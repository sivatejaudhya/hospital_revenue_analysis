-- Find hospitals where avg billing > overall avg by more than 20%.

select Hospital, round(avg(Bill), 0) as Billing
from hospital.patients
group by Hospital
having Billing > 1.2 * (select round(avg(Bill), 0) as Billing from hospital.patients);