CREATE OR REPLACE VIEW public.cohort_analysis
AS WITH customer_revenue_cte AS (
         SELECT s.customerkey,
            s.orderdate,
            sum(s.quantity::double precision * s.netprice * s.exchangerate) AS total_net_revenue,
            count(s.orderkey) AS order_count,
            c.countryfull,
            c.statefull,
            c.age,
            concat(TRIM(BOTH FROM c.givenname), ' ', TRIM(BOTH FROM c.surname)) AS cleaned_name
           FROM sales s
             LEFT JOIN customer c USING (customerkey)
          GROUP BY s.customerkey, s.orderdate, c.countryfull, c.statefull, c.age, c.givenname, c.surname
        )
 SELECT customerkey,
    orderdate,
    total_net_revenue,
    order_count,
    countryfull,
    statefull,
    age,
    cleaned_name,
    min(orderdate) OVER (PARTITION BY customerkey) AS first_purchase_date,
    EXTRACT(year FROM min(orderdate) OVER (PARTITION BY customerkey)) AS cohort_year
   FROM customer_revenue_cte cr;