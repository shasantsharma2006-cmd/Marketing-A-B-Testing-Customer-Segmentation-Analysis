create database Marketing_Campaign ;
use marketing_campaign;
CREATE TABLE raw_data (
    ID INT PRIMARY KEY,
    Birth_Year INT,
    Education VARCHAR(20),
    Marital_Status VARCHAR(20),
    Income DECIMAL(10,2),
    Kidhome INT,
    Teenhome INT,
    Dt_Customer VARCHAR(20),  
    Recency INT,
    MntWines INT, MntFruits INT, MntMeatProducts INT,
    MntFishProducts INT, MntSweetProducts INT, MntGoldProds INT,
    NumDealsPurchases INT, NumWebPurchases INT, NumCatalogPurchases INT,
    NumStorePurchases INT, NumWebVisitsMonth INT,
    AcceptedCmp1 INT, AcceptedCmp2 INT,  AcceptedCmp3 INT, AcceptedCmp4 INT, AcceptedCmp5 INT, Response INT,
    Complain INT, Z_CostContact INT, Z_Revenue INT
);
Select * from raw_data;

describe raw_data;

Select Dt_customer from raw_data;

alter table raw_data change column Dt_customer cust_join_date date ;

select count(*) from raw_data where Id is null ;
select count(*) from raw_data where Birth_Year is null ;
select count(*) from raw_data where Education is null ;
select count(*) from raw_data where marital_status is null ;
select count(*) from raw_data where Income is null ;
select count(*) from raw_data where kidhome is null ;
select count(*) from raw_data where Teenhome is null ;
select count(*) from raw_data where cust_join_date is null ;
select count(*) from raw_data where recency is null ;
select count(*) from raw_data where mntwines is null ;
select count(*) from raw_data where mntfruits is null ;
select count(*) from raw_data where mntMeatProducts is null ;
select count(*) from raw_data where mntFishProducts is null ;
select count(*) from raw_data where mntSweetProducts is null ;
select count(*) from raw_data where NumdealsPurchases is null ;
select count(*) from raw_data where NumwebPurchases is null ;
select count(*) from raw_data where NumcatalogPurchases is null ;
select count(*) from raw_data where NumstorePurchases is null ;
select count(*) from raw_data where NumWebvisitsMonth is null ;
select count(*) from raw_data where AcceptedCmp1 is null ;
select count(*) from raw_data where AcceptedCmp2 is null ;
select count(*) from raw_data where AcceptedCmp3 is null ;
select count(*) from raw_data where AcceptedCmp4 is null ;
select count(*) from raw_data where AcceptedCmp5 is null ;
select count(*) from raw_data where response is null ;
select count(*) from raw_data where complain is null ;
select count(*) from raw_data where Z_CostContact is null ;
select count(*) from raw_data where Z_revenue is null ;

Select distinct(Education) from raw_data;

Select * from raw_data where education = '2n Cycle'; /* update its value from 2n cycle */

Select distinct(Marital_status) from raw_data; /* update its value from Yolo and absurd */

Select birth_year from raw_data order by birth_year; /* remove 1893,1899,1900*/
delete from raw_data WHERE birth_year < 1940;

Select min(Income),Max(income),avg(income) from raw_data;

ALTER TABLE raw_data DROP COLUMN Z_CostContact;
ALTER TABLE raw_data DROP COLUMN Z_Revenue;
