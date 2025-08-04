SELECT 
  round(sum(sales)::numeric, 2) as total_sales,
  Round(AVG(sales)::numeric, 2) as avg_sales,
  round(AVG(rating)::numeric, 2) as avg_rating
FROM blinkit

--total sales by fat cotent
SELECT
  item_fat_content,
  COUNT(*) AS count_of_orders,
  AVG(sales) AS avg_sales,
  SUM(sales) AS total_sales,
  AVG(rating) AS avg_rating
FROM blinkit
WHERE outlet_establishment_year = 2022
GROUP BY
  item_fat_content
ORDER BY
  total_sales DESC;

--total sales by item type
SELECT
  item_type,
  SUM(sales) AS total_sales,
  COUNT(*) AS count_of_orders,
  AVG(sales) AS avg_sales,
  AVG(rating) AS avg_rating
FROM blinkit
GROUP BY
  item_type
ORDER BY
  total_sales DESC

--total sales by outlet location type and fat content type

SELECT 
    outlet_location_type,
    COALESCE("Low Fat", 0) AS low_fat,
    COALESCE("Regular", 0) AS regular
FROM (
    SELECT 
        outlet_location_type, 
        item_fat_content,
        SUM(sales) AS total_sales
    FROM blinkit
    GROUP BY 
        outlet_location_type,
        item_fat_content
) AS SourceTable
PIVOT (
    SUM(total_sales) 
    FOR item_fat_content IN ('Low Fat' AS "Low Fat", 'Regular' AS "Regular")
) AS PivotTable
ORDER BY outlet_location_type;

--total sales by outlet establishment year

SELECT
  outlet_establishment_year,
  sum(sales) as total_sales
from blinkit
GROUP BY
  outlet_establishment_year
ORDER BY
  outlet_establishment_year


--percentage of sales by outlet size

SELECT 
    outlet_size,
    ROUND(CAST(SUM(sales) AS numeric), 2) AS total_sales,
    ROUND(CAST(SUM(sales) * 100.0 AS numeric) / 
          NULLIF(CAST(SUM(SUM(sales)) OVER() AS numeric), 0), 2) AS sales_percentage
FROM 
    blinkit
GROUP BY 
    outlet_size
ORDER BY 
    outlet_size;

--sales by outlet location

SELECT
  outlet_location_type,
  ROUND(SUM(sales)::numeric, 2) as total_sales,
  ROUND(CAST(SUM(sales) * 100.0 AS numeric) / 
          NULLIF(CAST(SUM(SUM(sales)) OVER() AS numeric), 0), 2) AS sales_percentage,
  ROUND(avg(sales)::numeric, 2) as avg_sales,
  count(*) as no_of_items,
  ROUND(avg(rating)::numeric, 2) as avg_rating
from blinkit
GROUP BY
  outlet_location_type
order BY
  total_sales DESC

--all metrics by outlet type
SELECT
  outlet_type,
  ROUND(SUM(sales)::numeric, 2) as total_sales,
  ROUND(CAST(SUM(sales) * 100.0 AS numeric) / 
          NULLIF(CAST(SUM(SUM(sales)) OVER() AS numeric), 0), 2) AS sales_percentage,
  ROUND(avg(sales)::numeric, 2) as avg_sales,
  count(*) as no_of_items,
  ROUND(avg(rating)::numeric, 2) as avg_rating
from blinkit
GROUP BY
  outlet_type
order BY
  total_sales DESC