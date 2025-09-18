-- Show hospital-wise total revenue.


select distinct Hospital, round(sum(Bill), 0) as revenue from hospital.patients
group by Hospital;