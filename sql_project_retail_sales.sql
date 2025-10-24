select * FROM retail_sales;
SELECT count(*) FROM retail_sales;
select count(sale_time) from retail_sales
where age > 30 and age < 50;

SELECT * FROM retail_sales
WHERE sale_date='2022--16';

SELECT 
  *
FROM retail_sales
WHERE 
    category = 'Clothing'
    AND 
    TO_CHAR(sale_date, 'YYYY-MM') = '2022-11'
    AND
    quantiy >= 4;

SELECT * FROM retail_sales
Where category = 'Clothing'
AND quantiy >=4;

SELECT gender, category, COUNT(transactions_id) as total_trans FROM retail_sales
group by gender, category
order by 1;



WITH monthly_avg AS (
    SELECT
        EXTRACT(YEAR FROM sale_date) AS year,
        EXTRACT(MONTH FROM sale_date) AS month,
        AVG(total_sale) AS avg_sale
    FROM retail_sales
    GROUP BY 1, 2
)
SELECT year, month, avg_sale
FROM (
    SELECT
        year,
        month,
        avg_sale,
        RANK() OVER (PARTITION BY year ORDER BY avg_sale DESC) AS month_rank
    FROM monthly_avg
) t
WHERE month_rank = 1;

select gender, customer_id, SUM(total_sale) as total_sales from retail_sales
group by 1,2
order by 2 DESC;

SELECT 
    category,    
    COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM retail_sales
GROUP BY category;



