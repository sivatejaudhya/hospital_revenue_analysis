-- Rank insurance providers by year-over-year growth in claims.

with yearly_revenue as (
select Insurance,
	   year(AdmissionDate) as adm_year,
	   round(sum(Bill), 0) as revenue
from hospital.patients
group by Insurance, year(AdmissionDate)
),

growth as (
select a.Insurance, a.adm_year,
	   round((a.revenue - b.revenue) / b.revenue * 100, 2) as yoy_growth
from yearly_revenue a
join yearly_revenue b
on a.Insurance = b.Insurance
and a.adm_year = b.adm_year + 1
)

select Insurance, adm_year, yoy_growth,
rank() over (partition by adm_year order by yoy_growth) as Ranking
from growth;