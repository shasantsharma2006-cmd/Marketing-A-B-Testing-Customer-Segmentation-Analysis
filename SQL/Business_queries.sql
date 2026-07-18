-- which income group spends the most
Select Income_group,
    ROUND(COUNT(*)/(SELECT COUNT(*) FROM dim_customer)*100, 1) AS pct_of_customers,
    ROUND(SUM(Total_Spending)/(SELECT SUM(Total_Spending) FROM dim_customer)*100, 1) AS pct_of_spending from dim_customer group by Income_group;
-- which income purchases the most
Select COUNT(*)/(SELECT COUNT(*) FROM dim_customer)*100  AS pct_of_customers,
sum(Total_Purchases)/(Select sum(Total_Purchases) from dim_customer)*100 as pct_of_purchases,Income_group from dim_customer group by Income_group;

Select COUNT(*)/(SELECT COUNT(*) FROM dim_customer)*100  AS pct_of_customers,
 (sum(Total_Campaigns_Accepted)/(Select sum(Total_Campaigns_Accepted) from dim_customer) )*100 as percentage_camp_accepted
,Income_group from dim_customer group by Income_group;

Select campaignId,Avg(accepted) *100 as percentage_accepted
from Fact_campaign
group by  campaignId;

Select ProductCategory, Sum(amount) as total_spend
from Fact_sales
group by ProductCategory
order by total_spend desc;

Select channel, Sum(purchasecount) as total_purchase
from fact_channel
group by channel ;

select sum(Total_Purchases) as total_purchases,Education,AVG(Total_Purchases) from dim_customer group by Education;

select sum(Total_Purchases) as total_purchases,Marital_Status,AVG(Total_Purchases) from dim_customer group by Marital_Status;

select sum(Total_Purchases) as total_purchases,Total_Children,AVG(Total_Purchases) from dim_customer group by Total_Children;

SELECT ProductCategory, 
       COUNT(*) AS total_customers,
       SUM(CASE WHEN Amount > 0 THEN 1 ELSE 0 END) AS buyers,
       ROUND(SUM(CASE WHEN Amount > 0 THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS pct_who_buy
FROM Fact_Sales
GROUP BY ProductCategory
ORDER BY pct_who_buy DESC;

SELECT ProductCategory,
       SUM(Amount) AS total_revenue,
       ROUND(AVG(CASE WHEN Amount > 0 THEN Amount END), 1) AS avg_spend_among_buyers
FROM Fact_Sales
GROUP BY ProductCategory
ORDER BY total_revenue DESC;
