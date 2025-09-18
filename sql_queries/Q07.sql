-- Count number of patients by admission type (Elective, Emergency, Urgent)

select distinct AdmissionType as adm_type,
	   count(Name) as pts from hospital.patients
group by AdmissionType
order by AdmissionType;