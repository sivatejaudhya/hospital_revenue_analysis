-- Show the total revenue (sum of billing amount)

select round(sum(Bill), 0) from hospital.patients;