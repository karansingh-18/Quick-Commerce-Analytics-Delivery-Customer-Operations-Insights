select * from Blinkit_data 

select count(*) from Blinkit_data

UPDATE Blinkit_data
SET Item_Fat_Content =
CASE 
WHEN Item_Fat_Content IN ('lf','LF','low fat') THEN 'Low Fat'
WHEN Item_Fat_Content = 'reg' THEN 'Regular'
ELSE Item_Fat_Content
END

SELECT DISTINCT(Item_Fat_Content) FROM Blinkit_data

---------------------------------------------------------------------------------
--1.Totla sales in million
SELECT 
    CONCAT(
        CAST(SUM(Total_Sales) / 1000000 AS DECIMAL(10,2)),
        ' Million'
    ) AS Total_Sales_Million
FROM Blinkit_data;

---------------------------------------------------------------------------------
--2.AVG Sales

SELECT  CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_sale
FROM Blinkit_data;
---------------------------------------------------------------------------------
--3.Number of items
    
SELECT COUNT(*) AS Number_Of_Items FROM Blinkit_data

--4.AVG RATING

SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM blinkit_data;
---------------------------------------------------------------------------------

--5.Total Sales by Fat Content with Average Sales, Units Sold, and Average Rating
select * from Blinkit_data 

SELECT Item_Fat_Content,
CONCAT(CAST(SUM(Total_Sales) / 1000 AS DECIMAL(10,2)),' K') AS Total_Sales_Thousand,
CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_sale,
COUNT(*) AS Number_Of_Items,
CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM Blinkit_data
GROUP  BY Item_Fat_Content
ORDER BY Total_Sales_Thousand DESC
---------------------------------------------------------------------------------
--6.Total Sales by Item Type with Average Sales, Units Sold, and Average Rating
select * from Blinkit_data 

SELECT  Item_Type,
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_sale,
COUNT(*) AS Number_Of_Items,
CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM Blinkit_data
GROUP  BY Item_Type
ORDER BY Total_Sales DESC ;


---------------------------------------------------------------------------------
--7.Fat Content by Outlet for Total Sales
select * from Blinkit_data 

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
---------------------------------------------------------------------------------
--8.Total Sales by Outlet Establishment year
select * from Blinkit_data

SELECT Outlet_Establishment_Year,
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_sale,
COUNT(*) AS Number_Of_Items,
CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Ratin
FROM blinkit_data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year
---------------------------------------------------------------------------------
--9.Percentage of Sales by Outlet Size

select * from Blinkit_data

SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;
---------------------------------------------------------------------------------
--10.Sales by Outlet Location
select * from Blinkit_data

SELECT Outlet_Location_Type,
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Average_sale,
COUNT(*) AS Number_Of_Items,
CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating,
CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;
---------------------------------------------------------------------------------
--11.All Metrics by Outlet Type:
select * from Blinkit_data

SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM blinkit_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC




