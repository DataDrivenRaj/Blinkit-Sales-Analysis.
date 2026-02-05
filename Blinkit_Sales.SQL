use blinkitdb
select count(*) from blinkit_data

UPDATE blinkit_data
set Item_Fat_Content = 
CASE
WHEN Item_Fat_Content IN ('LF', 'low fat') Then 'Low Fat'
WHEN Item_Fat_Content = 'reg' Then 'Regular'
Else Item_Fat_Content
END

SELECT DISTINCT(Item_Fat_Content) from blinkit_data

--Total Sales in Millions
select cast(sum(Sales)/1000000 as Decimal(10,2)) as total_sales_in_millions 
from blinkit_data

--  The Average revenue Per Sale
Select Cast(AVG(Sales) as Decimal(10,0)) as Ave_Sales 
from blinkit_data


-- The total count of different item sold
Select Count(*) AS NO_of_item
from blinkit_data 

--total sales for Low Fat
select cast(sum(Sales)/1000000 as Decimal(10,2)) as total_sales_in_millions 
from blinkit_data
where Item_Fat_Content = 'Low Fat'

--Average Ratings
Select cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data

--total sales by fat content
select Item_Fat_Content, 
cast(sum(Sales) as decimal(10,2)) as Total_sales,
Cast(AVG(Sales) as Decimal(10,0)) as Ave_Sales,
Count(*) AS NO_of_item,
cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data
group by  Item_Fat_Content
order by Total_sales



--total sales by item type 
-- top 5 
select top 5 Item_Type,
cast(sum(Sales) as decimal(10,2)) as Total_sales,
Cast(AVG(Sales) as Decimal(10,0)) as Ave_Sales,
Count(*) AS NO_of_item,
cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data
group by  Item_Type
order by Total_sales desc


--total sales by item type 
-- Bottom 5
select top 5 Item_Type,
cast(sum(Sales) as decimal(10,2)) as Total_sales,
Cast(AVG(Sales) as Decimal(10,0)) as Ave_Sales,
Count(*) AS NO_of_item,
cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data
group by  Item_Type
order by Total_sales asc


select * from blinkit_data
-- fat content by outlet for total sales 
select Outlet_Location_Type, Item_Fat_Content,
cast(sum(Sales) as decimal(10,2)) as Total_sales,
Cast(AVG(Sales) as Decimal(10,0)) as Ave_Sales,
Count(*) AS NO_of_item,
cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data
group by Outlet_Location_Type, Item_Fat_Content
order by Total_sales asc


select Outlet_Location_Type,
ISNULL([Low Fat],0) as Low_Fat,
ISNULL ([Regular],0) as Regular
from
(
select Outlet_Location_Type, Item_Fat_Content,
cast(sum(Sales) as decimal(10,2)) as Total_sales
from blinkit_data
group by Outlet_Location_Type, Item_Fat_Content
) as source_table

pivot
(
sum(Total_sales)
for Item_Fat_Content in ([Low Fat],[Regular])
) as pivot_table
order by Outlet_Location_Type;


-- Total sales by outlet establishment

select Outlet_Establishment_Year, 
cast(sum(Sales) as decimal(10,2)) as total_sales
from blinkit_data
Group By Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year


select * from blinkit_data


--Percentage of sales by outlet size
Select Outlet_Size, 
cast(sum(Sales) as decimal (10,2)) as total_sales,
cast((sum(Sales)*100 / sum( sum(Sales)) OVER()) as decimal(10,2))AS Sales_percentage
from blinkit_data
group by Outlet_Size

select * from blinkit_data

--Sales by outlet Location Type
select Outlet_Location_Type,
cast(sum(Sales) as decimal(10,2)) as Total_sales,
Cast(AVG(Sales) as Decimal(10,1)) as Ave_Sales,
Count(*) AS NO_of_item,
cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data
group by  Outlet_Location_Type
order by Total_sales desc

select * from blinkit_data

-- all metrices by outlet type
select Outlet_Type,
cast(sum(Sales) as decimal(10,2)) as Total_sales,
Cast(AVG(Sales) as Decimal(10,1)) as Ave_Sales,
cast((sum(Sales)*100 / sum( sum(Sales)) OVER()) as decimal(10,2))AS Sales_percentage,
Count(*) AS NO_of_item,
cast(Avg(Rating)as decimal(10,2)) as avg_rating
from blinkit_data
group by  Outlet_Type
order by Total_sales desc

   
 
 