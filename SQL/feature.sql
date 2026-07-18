ALTER TABLE raw_data
ADD COLUMN Age INT,
ADD COLUMN Total_Spending INT,
ADD COLUMN Total_Purchases INT,
ADD COLUMN Total_Children INT,
ADD COLUMN Total_Campaigns_Accepted INT,
ADD COLUMN Customer_Tenure_Days INT,
ADD COLUMN Income_Group VARCHAR(10);

UPDATE raw_data
SET
    Age = 2014 - Birth_Year,
    
    Total_Spending = MntWines + MntFruits + MntMeatProducts 
                      + MntFishProducts + MntSweetProducts + MntGoldProds,

    Total_Purchases = NumDealsPurchases + NumWebPurchases 
                        + NumCatalogPurchases + NumStorePurchases,

    Total_Children = Kidhome + Teenhome,

    Total_Campaigns_Accepted = AcceptedCmp1 + AcceptedCmp2 + AcceptedCmp3 
                                 + AcceptedCmp4 + AcceptedCmp5 + Response,

    Customer_Tenure_Days = DATEDIFF('2014-06-29', cust_join_date),

    Income_Group = CASE
        WHEN Income < 35000 THEN 'Low'
        WHEN Income BETWEEN 35000 AND 68000 THEN 'Mid'
        ELSE 'High'
    END; 
    
    CREATE VIEW Dim_Customer AS
    
SELECT ID AS CustomerID, Birth_Year, Age, Education, Marital_Status, Income, Income_Group,
	Total_Children, cust_join_date, Recency, Customer_Tenure_Days,
       NumWebVisitsMonth, Complain, Total_Spending, Total_Purchases, Total_Campaigns_Accepted
FROM raw_data;
    
    CREATE VIEW Fact_Sales AS
SELECT ID as CustomerID, 'Wines' as ProductCategory, MntWines as Amount FROM raw_data
UNION ALL
SELECT ID, 'Fruits', MntFruits FROM raw_data
UNION ALL
SELECT ID, 'Meat', MntMeatProducts FROM raw_data
UNION ALL
SELECT ID, 'Fish', MntFishProducts FROM raw_data
UNION ALL
SELECT ID, 'Sweets', MntSweetProducts FROM raw_data
UNION ALL
SELECT ID, 'Gold', MntGoldProds FROM raw_data;

CREATE VIEW Fact_Campaign AS
SELECT ID as CustomerID, 'Cmp1' as CampaignID, AcceptedCmp1 as Accepted FROM raw_data
UNION ALL
SELECT ID, 'Cmp2', AcceptedCmp2 FROM raw_data
UNION ALL
SELECT ID, 'Cmp3', AcceptedCmp3 FROM raw_data
UNION ALL
SELECT ID, 'Cmp4', AcceptedCmp4 FROM raw_data
UNION ALL
SELECT ID, 'Cmp5', AcceptedCmp5 FROM raw_data
UNION ALL
SELECT ID, 'Response', Response FROM raw_data;

CREATE VIEW Fact_Channel AS
SELECT ID as CustomerID, 'Web' as Channel, NumWebPurchases as PurchaseCount FROM raw_data
UNION ALL
SELECT ID, 'Catalog', NumCatalogPurchases FROM raw_data
UNION ALL
SELECT ID, 'Store', NumStorePurchases FROM raw_data
UNION ALL
SELECT ID, 'Deals', NumDealsPurchases FROM raw_data;
