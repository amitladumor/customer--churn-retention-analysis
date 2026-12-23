USE customer_churn;
SELECT COUNT(*)
FROM `telco-customer-churn`;

SELECT COUNT(DISTINCT customerID)
FROM `telco-customer-churn`;

SELECT 
COUNT(*) AS total_rows,
SUM(TotalCharges IS NULL) AS null_total_charges,
SUM(tenure = 0) AS zero_tenure_customers
FROM `telco-customer-churn`; 

SELECT COUNT(*)
FROM `telco-customer-churn`
WHERE TRIM(TotalCharges) = '';

SELECT 
  MIN(customerID) AS first_customer,
  MAX(customerID) AS last_customer
  FROM `telco-customer-churn`;

SELECT 
COUNT(*) AS total_rows,
COUNT(DISTINCT customerID) AS unique_customers
FROM `telco-customer-churn`;

CREATE TABLE churn_bacup AS
SELECT *
FROM `telco-customer-churn`;

USE customer_churn;
SELECT COUNT(*) AS total_customers
FROM `telco-customer-churn`;

USE customer_churn;

CREATE TABLE churn_staging (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen VARCHAR(5),
    Partner VARCHAR(10),
    Dependents VARCHAR(10),
    tenure VARCHAR(10),
    PhoneService VARCHAR(10),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(10),
    PaymentMethod VARCHAR(50),
    MonthlyCharges VARCHAR(20),
    TotalCharges VARCHAR(30),
    Churn VARCHAR(10)
);
SELECT COUNT(*)
FROM churn_staging;
USE customer_churn;
SHOW TABLES;

SELECT COUNT(*) FROM churn_bacup;
SELECT COUNT(*) FROM churn_staging;
SELECT COUNT(*) FROM `telco-customer-churn`;
SELECT COUNT(*) FROM churn_staging;
SELECT COUNT(*) FROM churn_bacup;

SELECT COUNT(*)
FROM churn_staging;

SELECT COUNT(*)
FROM churn_staging
WHERE TRIM(TotalCharges) = ' ';

SELECT COUNT(*)
FROM churn_staging
WHERE TotalCharges IS NULL;

SELECT customerID , TotalCharges
FROM churn_staging
WHERE customerID = '4472-LVGI';

SELECT COUNT(*)
FROM churn_staging
WHERE TotalCharges  = ' ';

DESCRIBE churn_staging;

CREATE TABLE telco_customer_churn AS
SELECT
    customerID,
    gender,
    CAST(SeniorCitizen AS UNSIGNED) AS SeniorCitizen,
    Partner,
    Dependents,
    CAST(tenure AS UNSIGNED) AS tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    CAST(MonthlyCharges AS DECIMAL(10,2)) AS MonthlyCharges,
    CAST(NULLIF(TotalCharges, '') AS DECIMAL(10,2)) AS TotalCharges,
    Churn
FROM churn_staging;

SELECT
    customerID,
    SeniorCitizen,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM churn_staging
LIMIT 5;

SELECT MonthlyCharges
FROM churn_staging
WHERE MonthlyCharges NOT REGEXP '^[0-9]+([.][0-9]+)?$'
LIMIT 10;

SELECT TotalCharges
FROM churn_staging
WHERE TotalCharges <> ''
AND TotalCharges NOT REGEXP '^[0-9]+([.][0-9]+)?$'
LIMIT 10;

SELECT COUNT(*) FROM churn_staging;

SELECT
SeniorCitizen,
COUNT(*) AS total_records
FROM churn_staging
GROUP BY SeniorCitizen;

SELECT 
CAST(monthlyCharges  AS DECIMAL(10,2)),
CAST(Totalcharges AS DECIMAL(10,2))
FROM churn_staging
LIMIT 5;

SELECT CAST(tenure AS UNSIGNED)
FROM churn_staging;

CREATE TABLE telco_customer_churn AS
SELECT
    customerID,
    gender,
    CAST(SeniorCitizen AS UNSIGNED) AS SeniorCitizen,
    Partner,
    Dependents,
    CAST(tenure AS UNSIGNED) AS tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    CAST(MonthlyCharges AS DECIMAL(10,2)) AS MonthlyCharges,
    CASE
        WHEN TotalCharges = '' THEN NULL
        ELSE CAST(TotalCharges AS DECIMAL(10,2))
    END AS TotalCharges,
    Churn
FROM churn_staging;

SELECT
    CAST(SeniorCitizen AS UNSIGNED) AS SeniorCitizen,
    CAST(tenure AS UNSIGNED) AS tenure,
    CAST(MonthlyCharges AS DECIMAL(10,2)) AS MonthlyCharges
FROM churn_staging
LIMIT 10;

SELECT
    customerID,
    CONCAT('[', TotalCharges, ']') AS raw_value,
    LENGTH(TotalCharges) AS value_length
FROM churn_staging
WHERE TotalCharges NOT REGEXP '^[0-9]+([.][0-9]+)?$'
LIMIT 20;

SELECT COUNT(*)
FROM churn_staging
WHERE TotalCharges = ' ';

CREATE TABLE telco_customer_churn AS
SELECT
    customerID,
    gender,
    CAST(SeniorCitizen AS UNSIGNED) AS SeniorCitizen,
    Partner,
    Dependents,
    CAST(tenure AS UNSIGNED) AS tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    CAST(MonthlyCharges AS DECIMAL(10,2)) AS MonthlyCharges,
    CAST(NULLIF(TRIM(TotalCharges), '') AS DECIMAL(10,2)) AS TotalCharges,
    Churn
FROM churn_staging;

SELECT 
  COUNT(*) AS Total_Customers,
  SUM(Churn = 'Yes') AS Churned_customers,
  SUM(Churn = 'No') AS Retained_customers,
  ROUND(
           SUM(Churn = 'Yes') * 100.0 / COUNT(*),2
           ) AS Churn_Rate
FROM telco_customer_churn;  
 
 SELECT 
    CASE
       WHEN tenure BETWEEN 0 AND 11 THEN'1 - 11 month' 
       WHEN tenure BETWEEN 12 AND 23 THEN'12 - 23 month'
       WHEN tenure BETWEEN 24 AND 35 THEN'24 - 35 month'
       WHEN tenure BETWEEN 36 AND 47 THEN'36 - 47 month'
       WHEN tenure BETWEEN 48 AND 59 THEN'48 - 59 month'
       ELSE '60 - 72month'
    END AS tenure_Group,
   COUNT(*) AS Total_Customers,
   SUM(Churn = 'Yes') AS Churned_Customers,
   ROUND(
           SUM(Churn = 'Yes') * 100.0 / COUNT(*),
           2) AS Churn_Rate
      FROM telco_customer_churn
      GROUP BY Tenure_Group
      ORDER BY MIN(tenure);
     
SELECT 
       InternetService,
       COUNT(*) AS Total_Customers,
       SUM(Churn = 'yes') AS Churned_Customers,
       ROUND(
               SUM(Churn = 'Yes') * 100.0 / COUNT(*),
               2) AS Churn_Rate
 FROM telco_customer_churn
 GROUP BY InternetService
 ORDER BY Churn_Rate DESC;
 
SELECT 
       PaymentMethod,
       COUNT(*) AS Total_Customers,
       SUM(Churn = 'Yes') AS Churnrd_Customers,
       ROUND(
               SUM(Churn = 'Yes') * 100.0 / COUNT(*),
               2) AS Churn_Rate
FROM telco_customer_churn
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;

SELECT
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,
    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate
FROM telco_customer_churn
WHERE PaymentMethod = 'Electronic check';
   
SELECT
    1071 AS Churned_Customers,
    2365 AS Total_Customers,
    ROUND(1071 * 100.0 / 2365, 4) AS Churn_Rate;
    
    SELECT 
       MIN(MonthlyCharges) AS Minimum_Charges,
       MAX(MonthlyCharges) AS Maximum_Charges,
       COUNT(*) AS Total_Customers
  FROM telco_customer_churn;     
    
 SELECT
    CASE 
         WHEN MonthlyCharges>= 0 AND MonthlyCharges < 20 THEN '0 - 20'
         WHEN MonthlyCharges>= 20 AND MonthlyCharges < 40 THEN '20 - 40'
         WHEN MonthlyCharges>= 40 AND MonthlyCharges < 60 THEN '40 - 60'
         WHEN MonthlyCharges>= 60 AND MonthlyCharges < 80 THEN '60 - 80'
         WHEN MonthlyCharges>= 80 AND MonthlyCharges < 100 THEN '80 - 100'
       ELSE '100 - 120'
   END AS Charge_Group,
COUNT(*) AS Total_Customers,
SUM(Churn = 'Yes') AS Churnes_Customers,
ROUND(
         SUM(Churn = 'Yes') * 100.0 / COUNT(*),2
         ) AS Churn_Rate
FROM telco_customer_churn         
GROUP BY Charge_Group;
          