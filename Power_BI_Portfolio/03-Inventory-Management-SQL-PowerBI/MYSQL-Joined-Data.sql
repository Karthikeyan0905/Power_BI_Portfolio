

use PROD
SELECT * FROM prod.`prod env inventory dataset`;

UPDATE prod.`prod env inventory dataset`
SET `Product ID` = 7 WHERE `Product ID` = 21;

UPDATE prod.`prod env inventory dataset`
SET `Product ID` = 11 WHERE `Product ID` = 22;

--------------------------------------------------------------------------------------
USE PROD
              
SELECT * FROM prod.`prod env inventory dataset`;

create table Joined_Table as select 
             a.`Order Date (DD/MM/YYYY)`as `Order_Date_DD_MM_YYYY`,
             a.`Product ID` as `Product_ID`,
             a.`Availability`,
             a.`Demand`,
             b.`Product Name` as `Product_Name`,
             b.`Unit Price ($)` as `Unit_Price`
             from prod.`prod env inventory dataset` as a 
             left join prod.products as b
             on
             a.`Product ID` = b.`Product ID`
