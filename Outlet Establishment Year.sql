Select * From blinkit_data

Select Outlet_Establishment_Year,  
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Outlet_Establishment_Year
Order BY Outlet_Establishment_Year 