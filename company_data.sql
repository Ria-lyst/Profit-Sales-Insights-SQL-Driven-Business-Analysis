SELECT * FROM portfolio_projects.company_data;

 Rank products within each region by total profit using `RANK()` or `ROW_NUMBER()`;
 
SELECT 
    region,
    SUM(profit) AS total_profit,
    RANK() OVER (ORDER BY SUM(profit) DESC) AS profit_rank
FROM company_data
GROUP BY region
ORDER BY profit_rank;

Calculate the percentage of total sales contributed by **Online vs Store** channels for each region;

SELECT 
    Channel,
    Region,
    SUM(sales) AS total_sales,
    ROUND(SUM(sales) * 100.0 / SUM(SUM(sales)) OVER (), 2) AS sales_percentage
FROM company_data
GROUP BY Channel, Region
ORDER BY total_sales DESC;

Add a `Profit_Margin` field (`Profit / Sales * 100`) and find categories with the highest/lowest margins;

SELECT 
    Product_Category,
    SUM(Profit) AS total_profit,
    SUM(Sales) AS total_sales,
    (SUM(Profit) * 100.0 / SUM(Sales)) AS profit_margin
FROM company_data
GROUP BY Product_Category
ORDER BY profit_margin DESC;

 For each country, identify the **product category** that generated the highest sales;
 
WITH sales_rank AS (
    SELECT 
        Country,
        Product_Category,
        SUM(Sales) AS total_sales,
        RANK() OVER (PARTITION BY Country ORDER BY SUM(Sales) DESC) AS rnk
    FROM company_data
    GROUP BY Country, Product_Category
)
SELECT 
    Country,
    Product_Category,
    total_sales
FROM sales_rank
WHERE rnk = 1
ORDER BY Country;

Create a query that ranks regions globally by total sales and profit using;

WITH region_summary AS (
    SELECT 
        Region,
        SUM(Sales) AS total_sales,
        SUM(Profit) AS total_profit
    FROM company_data
    GROUP BY Region
)
SELECT 
    Region,
    total_sales,
    total_profit,
    DENSE_RANK() OVER (ORDER BY total_sales DESC) AS sales_rank,
    DENSE_RANK() OVER (ORDER BY total_profit DESC) AS profit_rank
FROM region_summary;






 



































































