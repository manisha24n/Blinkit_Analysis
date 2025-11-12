Select * from Blinkit_data

select count(*) from Blinkit_data
--- data clraning
update Blinkit_data
set Item_Fat_Content =
case
When Item_Fat_Content IN ('LF', 'low fat') Then 'Low Fat'
When Item_Fat_Content = 'reg' Then 'Regular'
else Item_Fat_Content
end;

Select distinct(Item_Fat_Content)from Blinkit_data


---Calculate total sales.

select cast(Sum(Total_Sales)/ 1000000  as decimal(10,2)) as Total_Sales_Millions
from Blinkit_data

--- Calculate Average Sales.

Select cast(Avg( Total_Sales) as decimal(10,0)) AS Avg_sales from Blinkit_data

---No of Items
select  count(*) as No_of_Item from Blinkit_data

---Average rating.

select CAST(avg(Rating) as decimal(10,1)) as Avg_rating
from Blinkit_data

----Total Sales by Fat Content..

Select Item_Fat_Content,
CAST(sum(Total_Sales) As decimal(10,2)) As Total_Sales,
CAST(avg(Total_Sales) As decimal(10,1)) As Avg_Sales,
count(*) as No_of_Item,
CAST(avg(Rating) as decimal(10,1)) as Avg_rating
from Blinkit_data
Where Outlet_Establishment_Year = 2022
Group By Item_Fat_Content
Order by Total_Sales DESC

---Total Sales by Item Type..
Select Item_Type,
cast(sum( Total_Sales) As Decimal(10,2)) As Total_Sales,
Cast(Avg(Total_Sales)AS decimal( 10,1)) as Avg_Sales,
count(*) as No_of_Item,
Cast(Avg(Rating) As decimal(10,1)) as Avg_rating
from Blinkit_data
group by Item_Type
order by Total_Sales DESC

---Fat Content by Outlet for Total Sales.

SELECT 
    Outlet_Location_Type,
    ISNULL([Low Fat], 0) AS Low_Fat,
    ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT 
        Outlet_Location_Type, 
        Item_Fat_Content,
        CAST(SUM(Total_Sales) AS DECIMAL(10,1)) AS Total_Sales
    FROM Blinkit_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT
(
    SUM(Total_Sales)
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;

-- Total Sales by Outlet Establishment.

select Outlet_Establishment_Year,CAST(sum(Total_Sales) as decimal(10,2))
As Total_Sales
from Blinkit_data
Group by Outlet_Establishment_Year
order by Outlet_Establishment_Year

--- Percentage of Sales by Outlet Size.
Select 
Outlet_Size,
CAST(sum(Total_Sales) as decimal(10,2)) AS Total_Sales,
CAST((Sum(Total_Sales)
* 100.0 / sum(sum(Total_Sales)) over()) as
Decimal(10,2)) As Sales_Percentage
from Blinkit_data
group by Outlet_Size
order by Total_Sales DESC;	

---Sales by outlet Location
SELECT 
    Outlet_Location_Type,
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM Blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;

--- All metrics  by outlet types.

SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM Blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC
