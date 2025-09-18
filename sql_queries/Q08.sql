-- Top insurance providers by revenue contribution.

select distinct Insurance as providers,
	   round(sum(Bill), 1) as revenue from hospital.patients
group by Insurance
order by Insurance;