Select * From blinkit_data

Select Item_Type, 
		CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Item_Type
Order BY Total_Sales DESC
/*Want to find out total sales, Average sales,No of items,average rating by Item type so I use GROUP BY to connect the columns/
Used CAST and as decimal to put into 2 decimal places/
Used Order BY and DESC to show result in descending order*/

Select TOP 5 Item_Type, 
		CAST(SUM(Total_Sales)/1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Item_Type
Order BY Total_Sales_Thousands DESC
/*same as before but divided total sales by thousands to make answer cleaner/
Added TOP 5 and DECS to see highest items*/

Select TOP 5 Item_Type, 
		CAST(SUM(Total_Sales)/1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales,
		COUNT(*) AS NO_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating
From blinkit_data
Group by Item_Type
Order BY Total_Sales_Thousands ASC
/*same as before but divided total sales by thousands to make answer cleaner/
Added TOP 5 and ASC to see Lowest items*/