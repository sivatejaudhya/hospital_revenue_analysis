-- Calculate revenue concentration (top 10% patients contribute what % of total revenue).

use hospital;

with ranked_patients as (
 select Patient_ID, round(sum(Bill), 0) as patient_revenue,
		ntile(10) over (order by sum(Bill) desc) as decile
 from hospital.patients
 group by Patient_ID
)

select round(sum(patient_revenue) / (select round(sum(Bill), 0) from hospital.patients) * 100, 0) as top_revenue_share_percent
from ranked_patients
where decile = 1;