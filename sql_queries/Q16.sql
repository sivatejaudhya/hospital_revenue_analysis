--  Show cumulative revenue growth month by month

select date_format(AdmissionDate, "%Y-%m") as the_month,
	   round(sum(Bill), 2) as monthly_revenue,
       sum(round(sum(Bill), 2)) over (order by date_format(AdmissionDate, "%Y-%m")) as cummulative_revenue
from hospital.patients
group by the_month;