Select * From blinkit_data

Select Item_Fat_Content, CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
From blinkit_data
Group by Item_Fat_Content
Order BY Total_Sales DESC
/*Want to find out total sales by fat content type so I use GROUP BY to connect the columns/
Used CAST and as decimal to put into 2 decimal places/
Used Order BY and DESC to show result in descending order*/

Select Item_Fat_Content, 
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Item_Fat_Content
Order BY Total_Sales DESC
/*same as before but added the other queris into this*/

Select Item_Fat_Content, 
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales_2022,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales_2022,
		COUNT(*) AS NO_Of_Items_2022,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating_2022
From blinkit_data
WHERE Outlet_Establishment_Year = 2022
Group by Item_Fat_Content
Order BY Total_Sales_2022 DESC
/*same as before but added the other queris into this and isolated 2022*/
