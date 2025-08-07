-- What is the last name of the ContactName?

-- I need to extract the last name from ContactName by finding the space in the string with CHARINDEX 
-- and then using SUBSTRING to return everything after it.

-- Google search: how to extract the last name in sql? https://stackoverflow.com/questions/10921400/t-sql-substring-separating-first-and-last-name 

SELECT *
FROM [dbo].[v_w3_schools_customers];


SELECT ContactName,
       LEFT(ContactName, 4) AS FirstName,
       SUBSTRING(ContactName, 5, LEN(ContactName)) AS LastName
FROM dbo.t_w3_schools_customers;

SELECT ContactName,
       SUBSTRING(ContactName, 5, LEN(ContactName)) AS LastName
FROM dbo.t_w3_schools_customers;

;


