Select * From blinkit_data

Select Outlet_Location_Type, Item_Fat_Content,  
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Outlet_Location_Type, Item_Fat_Content
Order BY Total_Sales DESC
/*seperated approach*/

SELECT 
    Outlet_Location_Type,
    ROUND(SUM(CASE 
        WHEN Item_Fat_Content = 'Regular' THEN Total_Sales 
        ELSE 0 
    END), 2) AS Regular,
    ROUND(SUM(CASE 
        WHEN Item_Fat_Content = 'Low Fat' THEN Total_Sales 
        ELSE 0 
    END), 2) AS Low_Fat
FROM blinkit_data
GROUP BY Outlet_Location_Type;
/*no nested query or pivot function approach*/

select Outlet_Location_Type,
round(sum(case when Item_Fat_Content = 'Regular' then total_sales end),2) as Regular,
round(sum(case when Item_Fat_Content = 'Low Fat' then total_sales end),2) as Low_fat
from blinkit_data
group by Outlet_Location_Type
order by Outlet_Location_Type asc
/*no nested query or pivot function approach*/

SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM blinkit_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;
/*nested query approach*/

