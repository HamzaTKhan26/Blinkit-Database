Select * From blinkit_data

SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

Select Outlet_Location_Type,  
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
		CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Outlet_Location_Type
Order BY Total_Sales DESC 

Select Outlet_Type,  
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage,
		CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Outlet_Type
Order BY Total_Sales DESC 