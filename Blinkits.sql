Select * From blinkit_data

Select CAST(SUM(Total_Sales)/1000000 AS DECIMAL(10,2)) AS Total_Sales_Millions 
From blinkit_data
/* Calaculated total sales using sum and used cast to change amount of decimal places, divided by 1000000 to get result in millions/ 
10 refers to amount of numbers shown for answer before decimal and 2 for digits after decimal */

Select CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales 
From blinkit_data
/* Calaculated total sales using sum and used cast to change amount of decimal places,/ 
10 refers to amount of numbers shown for answer before decimal and 2 for digits after decimal */

Select CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_Sales 
From blinkit_data
/* Calaculated Average sales using AVG and used cast to change amount of decimal places,/ 
10 refers to amount of numbers shown for answer before decimal and 0 for digits after decimal */

Select COUNT(*) AS NO_Of_Items From blinkit_data
/*Count total rows to see how many items*/

Select CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS LowFatItem_Sales 
From blinkit_data
WHERE Item_Fat_Content = 'Low Fat'
/* Calaculated total sales of LowFat items using sum and used cast to change amount of decimal places, 
10 refers to amount of numbers shown for answer before decimal and 2 for digits after decimal */

Select CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS total2022_Sales 
From blinkit_data
WHERE Outlet_Establishment_Year = 2022
/* Calaculated total sales of 2022 using sum and used cast to change amount of decimal places, 
10 refers to amount of numbers shown for answer before decimal and 2 for digits after decimal */

Select CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating 
From blinkit_data
/* Calaculated Average Rating using AVG and used cast to change amount of decimal places,/ 
10 refers to amount of numbers shown for answer before decimal and 0 for digits after decimal */

Select CAST(AVG(Rating) AS DECIMAL(10,2)) AS Average_Rating_2022 
From blinkit_data
WHERE Outlet_Establishment_Year = 2020
/* Calaculated Average Rating using AVG and used cast to change amount of decimal places,/ 
10 refers to amount of numbers shown for answer before decimal and 0 for digits after decimal/
Used where to specify year 2020*/