-- Count patients covered by each insurance provider.

select distinct Insurance, 
	   count(Name) from hospital.patients
group by Insurance;