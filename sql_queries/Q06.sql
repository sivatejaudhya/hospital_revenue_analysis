-- Find min, max, and avg billing per insurance provider.

select distinct Insurance,
       min(Bill),
       max(Bill),
       avg(Bill) from hospital.patients
group by Insurance;