Select * From blinkit_data

select count(*) From blinkit_data

UPDATE blinkit_data
SET Item_Fat_Content = 
CASE 
WHEN Item_Fat_Content IN ('LF','low fat') THEN 'Low Fat'
WHEN Item_Fat_Content = 'reg' THEN 'Regular'
ELSE Item_Fat_Content
END

Select DISTINCT(Item_Fat_Content) From blinkit_data