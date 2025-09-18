-- Build a view that shows insurance provider revenue split by admission type.

create view hospital.insurance_revenue as
select Insurance, AdmissionType, round(sum(Bill), 0) as Revenue
from hospital.patients
group by Insurance, AdmissionType;

-- Check the view in hospital schema