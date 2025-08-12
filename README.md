# Sales Analysis

## Overview
To uncover actionable insights across customer behavior, retention, and geographic performance in order to optimize marketing strategies, improve engagement, and drive revenue growth.


## Business Questions

1. **Customer segmentation**: Who are our most valuable customers?
2. **Cohort analysis**: How different
customer groups generate revenue?
3. **Retention analysis**: Which customers haven't purchased recently?
4. **Location based revenue**: Which countries generate lowest revenue?

## Analysis approach


### 1. Customer segmentation
- Categorized customers based on total lifetime value(LTV).
- Assigned customers to High, Mid, and Low-value segments.
- Calculated key metrics: total revenue.

Query: [1_query_.sql](/1_customer_segmentation.sql)

**Visualization:**

![Customer segmentation](/images/1_customer_segmentation.png)

**Key Findings:**

- High-value segment (25% of customers) generates 66% of revenue ($135.4M)
- Mid-value segment (50% of customers) generates 32% of revenue ($66.6M)
- Low-value segment (25% of customers)
generates 2% of revenue ($4.3M)

**Business insights**

- High-value segment (66% of revenue): Offer premium membership to 12,372 VIP customers - retention is critical, as each customer has a significant impact.
- Mid-value segment (32% of revenue): Introduce personalized upgrade plans. If successful, this group could double its contribution, unlocking $135.4M revenue opportunity.
- Low-value (2% of revenue):Launch re-engagement campaigns and price-sensitive promotions to boost purchase frequency and lift overall contribution.

### 2. Cohort analysis     
- Tracked revenue and customer count per cohorts.
- Cohorts were grouped by year of first purchase.
- Analyzed customer retention at cohort level.   

Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)

**Visualization:**

![Cohort Analysis](/images/2_cohort_revenue.png)

**Key Findings:**

- Revenue per customer is declining over time.
    - Cohorts from 2022-2024 **consistently underperform** compared to earlier cohorts.
    - NOTE: Despite rising net revenue, this trend likely reflects a **larger customer base**, not improved customer value.

**Business insights**

- **Customer value decreasing** over time, indicating a need for deeper analysis into engagement, retention, and monetization strategies.
- **Customer acquisition dropped in 2023**, signaling potential issues in marketing effectiveness or market saturation.
- With both **lowering lifetime value (LTV)** and **decreasing customer acquisition**, the company is facing a potential revenue decline.

### 3. Customer retention.

- Identified customers at risk of churning.
- Analyzed last purchase patterns.
- Calculated customer-specific metrics.


Query: [3_retention_analysis.sql](/3_retention_analysis.sql)

![Churn by cohort year](/images/3_churn_by_cohort_year.png)

**Key findings:**

- **Cohort churn stabilizes at ~90% after 2-3 years**, indicating a predictable long-term retention pattern.
- **Retention rates remain low (8-10%) across all cohorts**, suggesting the issue is systemic - not isolated to specific cohort.
- **Newer cohorts (2022 - 2023) mirror historical churn trends**, signaling that without intervention, future cohorts will likely follow the same pattern.

** Business insights**

- **Make a great first impression** : Focus on the first couple of years with welcome perks, loyalty rewards, and personalized offers to keep people interested and coming back.
- **Targeted win-back campaigns**: Prioritize re-engaging high-value churned customers. They more likely to be worth the effort.
- **Predict who might leave**: Use behavioral indicators customer-specific warning signs to proactively intervene before users leave.


 ### 4. Revenue analysis by country
 - Counted distinct customers per country. Identified markets with high and low customer density. Flagged regions with potential for acquisition growth.
 - Aggregated total net revenue by country. Detected underperformed regions for strategic review.
 - Calculated average revenue per customer. Pinpointed high-value customer markets. Flagged low-efficiency regions for upsell and engagement strategies.

 🖥️ Query: [4_revenue_analysis_by_country.sql](/4_revenue_analysis_by_country.sql)

 **📈 Visualization:**

 ![Revenue analysis by country](/images/4_revenue_analysis_by_country.png)

 📊 **Key Findings:**
 - **High average revenue, low customer count**. Countries like Canada, Australia, and Germany show: fewer customers but high average revenue per customer. These likely **high-value** customers. They may be more loyal, purchase higher-ticket items, or have higher lifetime value.

 - **High customer count but moderate average revenue**. The United States stands out. They have massive customer base, strong total revenue but average revenue per customer not the highest, indicates a **broad but mixed-value customer base**.  
 - **Low customer count, low average revenue**. Countries like Netherlands, Italy, France, and UK show smaller customer bases and lower average revenue. These mey be **underperforming markets or have untapped potential**.

**Business Insights**
 - Maintain or upscale engagement with **high-value** customers. Consider **VIP programs, exclusive offers**, or **personalized experiences** to retain and grow tis segment.
 - Segment U.S. customers into tiers(high, mid, low value). Focus marketing efforts on **upselling mid-value customers** and **re-engaging low-value customers**. Use **data-driven personalization** to increase per-customer revenue.
 - Investigate barriers: pricing, product-market fit, brand awareness? Consider **localized campaigns, partnerships**, or **market research** to boost engagement. Focus on **acquisition and onboarding strategies** to grow customer base and value.

 


## Strategic recommendations
### 1. Customer segmentation
- High-value segment (66% of revenue): Offer premium membership to 12,372 VIP customers - retention is critical, as each customer has a significant impact.
- Mid-value segment (32% of revenue): Introduce personalized upgrade plans. If successful, this group could double its contribution, unlocking $135.4M revenue opportunity.
- Low-value (2% of revenue):Launch re-engagement campaigns and price-sensitive promotions to boost purchase frequency and lift overall contribution.

### 2. Cohort analysis
- **Customer value decreasing** over time, indicating a need for deeper analysis into engagement, retention, and monetization strategies.
- **Customer acquisition dropped in 2023**, signaling potential issues in marketing effectiveness or market saturation.
- With both **lowering lifetime value (LTV)** and **decreasing customer acquisition**, the company is facing a potential revenue decline.

### 3. Customer retention.
- **Make a great first impression** : Focus on the first couple of years with welcome perks, loyalty rewards, and personalized offers to keep people interested and coming back.
- **Targeted win-back campaigns**: Prioritize re-engaging high-value churned customers. They more likely to be worth the effort.
- **Predict who might leave**: Use behavioral indicators customer-specific warning signs to proactively intervene before users leave.
### 4. Revenue analysis by country
**Business Insights**
 - Maintain or upscale engagement with **high-value** customers. Consider **VIP programs, exclusive offers**, or **personalized experiences** to retain and grow tis segment.
 - Segment U.S. customers into tiers(high, mid, low value). Focus marketing efforts on **upselling mid-value customers** and **re-engaging low-value customers**. Use **data-driven personalization** to increase per-customer revenue.
 - Investigate barriers: pricing, product-market fit, brand awareness? Consider **localized campaigns, partnerships**, or **market research** to boost engagement. Focus on **acquisition and onboarding strategies** to grow customer base and value.
## Technical details
**Database:** PostgreSQL

**Analysis tools:** PostgreSQL, DBeaver, PGadmin

**Visualization:** Tableau



