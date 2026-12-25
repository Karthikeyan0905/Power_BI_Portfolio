Create Database "Project 3"

Use "Project 3"

SELECT * FROM [dbo].[Products]
	SELECT * FROM [dbo].[Test+Environment+Inventory+Dataset]
------------------------------------------------------------------

SELECT * FROM [dbo].[Test+Environment+Inventory+Dataset] a
              LEFT JOIN
			  [dbo].[Products] b
			  on 
			  a.product_ID = b.product_ID


SELECT * INTO Joined_Table FROM (SELECT a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],b.[Product_Name],b.[Unit_Price]
              FROM [dbo].[Test+Environment+Inventory+Dataset] a
              LEFT JOIN
			  [dbo].[Products] b
			  on 
			  a.product_ID = b.product_ID) X
--------------------------------------------------------------------
Select * from Joined_Table
--------------------------------------------
--------------------------------------------

Create Database PROD
	Use PROD	


Select * From [dbo].[Prod Env Inventory Dataset]
Select * From [dbo].[Products]


SELECT DISTINCT Order_Date_DD_MM_YYYY FROM [dbo].[Prod Env Inventory Dataset]
WHERE Order_Date_DD_MM_YYYY is NULL or Order_Date_DD_MM_YYYY = ''

--21----> 7
--22----> 11
 
SELECT DISTINCT Product_ID FROM [dbo].[Prod Env Inventory Dataset]

UPDATE [dbo].[Prod Env Inventory Dataset]
SET Product_ID = 7 WHERE Product_ID = 21


UPDATE [dbo].[Prod Env Inventory Dataset]
SET Product_ID = 11 WHERE Product_ID = 22

SELECT DISTINCT Availability FROM [Prod Env Inventory Dataset]
---------------------------------------------------------------
SELECT * INTO Joined_Table FROM (SELECT a.[Order_Date_DD_MM_YYYY],a.[Product_ID],a.[Availability],a.[Demand],b.[Product_Name],b.[Unit_Price]
              FROM [dbo].[Prod Env Inventory Dataset] a
              LEFT JOIN
			  [dbo].[Products] b
			  on 
			  a.product_ID = b.product_ID) X

SELECT * FROM Joined_Table

