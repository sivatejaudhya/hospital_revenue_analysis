-- Find billing trend: total billing by year.

select year(AdmissionDate) as billing_year,
	   round(sum(Bill), 0) as billing from hospital.patients
group by year(AdmissionDate)
order by year(AdmissionDate);