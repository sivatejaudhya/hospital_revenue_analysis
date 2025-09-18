-- Show insurance provider with highest claim per condition

select Insurance, MedicalCondition, max(Bill) as HighestClaim
from hospital.patients
group by Insurance, MedicalCondition
order by Insurance;