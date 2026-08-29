CREATE DATABASE QACS_CH02;
USE QACS_CH02;
 
SELECT *
FROM CUSTOMER,ITEM,SALE,SALE_ITEM;

SELECT LastName,FirstName,Phone
FROM CUSTOMER;

SELECT  LastName,FirstName,Phone
FROM CUSTOMER 
WHERE FirstName = 'john';

SELECT LastName,FirstName,Phone
FROM CUSTOMER
WHERE FirstName LIKE 'D%';

 SELECT LastName, FirstName,Phone
 FROM CUSTOMER
 WHERE LastName LIKE '%ne';
 
SELECT
	max(subtotal),
    min(subtotal) 
FROM SALE;

SELECT 
avg(subtotal)
FROM SALE;

SELECT
COUNT(CustomerID)
FROM CUSTOMER;

SELECT LastName,FirstName
FROM CUSTOMER
GROUP BY LastName ,FirstName;

SELECT LastName,FirstName
FROM CUSTOMER
ORDER BY FirstName;

SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE CustomerID in (
		SELECT CustomerID 
        FROM SALE 
        WHERE Total > 100
)
ORDER BY LastName ASC, FirstName DESC;

SELECT CUSTOMER.FirstName,CUSTOMER.LastName,CUSTOMER.Phone
FROM CUSTOMER
WHERE CustomerID in (
	SELECT CustomerID
	FROM SALE
    WHERE SaleID IN (
		SELECT SaleItemID
        FROM SALE_ITEM
        where ItemID in (
			select ItemID 
            FROM ITEM
            WHERE ItemDescription = 'Desk Lamp'
        )
    )
)
ORDER BY LastName asc, FirstName desc;
describe ITEM;

SELECT  LastName, FirstName, Phone
from CUSTOMER as C 
join SALE as S
join SALE_ITEM as SI
join ITEM as I
where C.CustomerID = S.CustomerID
and S.SaleID = SI.SaleID
and SI.ItemID = I.ItemID
and I.ItemDescription = 'Desk Lamp'
ORDER BY C.LastName asc, C.FirstName desc;

SELECT LastName, FirstName, Phone
from CUSTOMER as C 
Join SALE as S on C.CustomerID = S.SaleID
join SALE_ITEM as SI on S.SaleID = SI.SaleID
join ITEM as I on SI.ItemID = I.ItemID
where I.ItemDescription = 'Desk Lamp'
ORDER BY LastName asc, FirstName desc;


SELECT 
    C1.LastName AS CustomerLastName, 
    C1.FirstName AS CustomerFirstName, 
    C2.LastName AS ReferredByLastName, 
    C2.FirstName AS ReferredByFirstName
FROM CUSTOMER AS C1
LEFT JOIN CUSTOMER AS C2 ON C1.ReferredBy = C2.CustomerID;















 
 





