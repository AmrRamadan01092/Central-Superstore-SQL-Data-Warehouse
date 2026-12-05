select * from Fact_Superstore
select * from Dim_Region

--Which states generate the highest sales? 
select r.State , round(sum(s.Sales),0) as Highest_Sales
from Dim_Region r
join Fact_Superstore s
on s.Postal_Code = r.Postal_Code
group by r.State
order by Highest_Sales desc ;

-- Which cities are most profitable? 
select top 10 r.City , round(SUM(s.Profit),0) as Highest_Profit
from Fact_Superstore s
join Dim_Region r
on s.Postal_Code = r.Postal_Code
group by r.City
order by Highest_Profit desc ;

-- Which customer segment performs best?
select c.segment , round(SUM(s.Sales),0) as Total_Sales  , ROUND(SUM(s.Profit), 0) AS Total_Profit
from Fact_Superstore s 
join Dim_Customer c
on s.Customer_ID = c.Customer_ID
group by c.segment 
order by Total_Sales desc ;

-- What are the monthly sales trends? 
select d.Year , d.Month_Name , round(SUM(s.Sales),0) as Total_Sales
from Fact_Superstore S
join Dim_Date d 
on s.Order_Date = d.Date_Key
group by d.Year , d.Month ,  d.Month_Name 
order by d.Year , d.Month  ;

-- Which product categories have the highest discounts? 
select p.Category , round(sum(s.Sales * s.Discount),0) as Total_Discount , ROUND(AVG(s.Discount) * 100, 2) AS Avg_Discount
from Fact_Superstore s 
join Dim_Product p 
on s.Product_ID = p.Product_ID
group by p.Category
order by Total_Discount desc ;

--Which states generate losses?
select r.State , round(SUM(s.Profit),0) as Total_Profit
from Fact_Superstore s 
join Dim_Region r 
on s.Postal_Code = r.Postal_Code 
group by r.State
having SUM(s.Profit) < 0 ;

----------------------------------------
--Sales analysis by state
select r.State , round(SUM(s.Sales),0) as Total_Sales , round(avg(s.Sales),0) as Average_Sales ,  round(sum(s.Profit),0) as Total_Profit
from Fact_Superstore s
join Dim_Region r 
on s.Postal_Code = r.Postal_Code 
group by State  ;

-----------------------------------------
--Average profit by product category.
select p.Category , round(AVG(s.Profit),1) as Average_Profit
from Fact_Superstore s 
join Dim_Product p
on s.Product_ID = p.Product_ID 
group by p.Category ;

------------------------------------------
-- Classify products as High Profit, Medium Profit, or Low Profit. 
select p.Product_Name ,ROUND(SUM(s.Profit), 0) AS Total_Profit ,
case 
	when sum(s.Profit) > 200 then 'High_Profit' 
	when sum(s.Profit) > 100 then 'Medium_Profit'
	else 'Low_Profit'
end as Products_Classification
from Fact_Superstore s 
join Dim_Product p 
on s.Product_ID = p.Product_ID
group by p.Product_Name
;
-------------------------------------
-- Categorize states by sales performance. 
select r.State , round(SUM(s.Sales),0) as Total_Sales ,
case
	when SUM(s.Sales) > 10000 then 'High_State'
	when SUM(s.Sales) > 5000 then 'Medium_State'
	else 'Low_State'
end
from Fact_Superstore s 
join Dim_Region r
on s.Postal_Code = r.Postal_Code
group by r.State ;

--------------------------------------
-- Products with profit higher than average
select p.Product_Name , round(SUM(s.Profit),0) as Total_Profit
from Dim_Product p
join Fact_Superstore s
on s.Product_ID = p.Product_ID
group by p.Product_Name 
having round(SUM(s.Profit),0) > (
				select round(AVG(Total_Profit ),0) 
				from( 
				select round(sum(Profit),0) as Total_Profit 
				from Fact_Superstore s1
				join Dim_Product p1
				on s1.Product_ID = p1.Product_ID
				group by p1.Product_Name) as T
				)
;
--------------------------------------
--States performing below average
select r.state , round(SUM(s.Sales),0) as Total_Sales 
from Fact_Superstore s 
join Dim_Region r 
on s.Postal_Code = r.Postal_Code
group by r.State
having round(SUM(s.Sales),0) < (
				select round(AVG(Total_Sales),0) 
				from (
				select round(SUM(s1.Sales),0) as Total_Sales from
				Fact_Superstore s1
				join Dim_Region r1
				on s1.Postal_Code = r1.Postal_Code
				group by r1.State) as T
				)
;

-------------------------------------------------------
--KPI calculations 

select sum(Sales) AS Total_Sales
from Fact_Superstore ;

select AVG(Profit) AS Average_Profit
from Fact_Superstore ;

select MAX(Sales) AS Maximum_Sales
from Fact_Superstore ;

select avg(Discount) * 100 AS Discount_Percentage
from Fact_Superstore ;

WITH Monthly_Sales AS (
    SELECT 
        d.Year,
        d.Month,
        d.Month_Name,
        SUM(s.Sales) AS Total_Sales
    FROM Fact_Superstore s
    JOIN Dim_Date d 
	ON s.Order_Date = d.Date_Key
    GROUP BY d.Year, d.Month, d.Month_Name
)
SELECT 
    curr.Year,
    curr.Month_Name,
    ROUND(curr.Total_Sales, 0) AS Current_Sales,
    ROUND(prev.Total_Sales, 0) AS Prev_Sales,
    ROUND(((curr.Total_Sales - prev.Total_Sales) / prev.Total_Sales) * 100, 1) AS Growth_Pct
FROM Monthly_Sales curr
LEFT JOIN Monthly_Sales prev
    ON curr.Year = prev.Year 
    AND curr.Month = prev.Month + 1
ORDER BY curr.Year, curr.Month;