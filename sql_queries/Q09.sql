-- Compare avg billing for Emergency vs Elective vs Urgent admissions

select distinct AdmissionType as admissions,
	   round(avg(Bill), 0) as avg_billing from hospital.patients
group by AdmissionType
order by AdmissionType;