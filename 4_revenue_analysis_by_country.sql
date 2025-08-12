SELECT 
  countryfull,
  COUNT(DISTINCT customerkey) AS customers,
  ROUND(SUM(total_net_revenue)::NUMERIC, 2) AS revenue,
  ROUND(SUM(total_net_revenue)::NUMERIC / COUNT(DISTINCT customerkey), 2) AS avg_revenue_per_customer
FROM cohort_analysis
GROUP BY countryfull
;