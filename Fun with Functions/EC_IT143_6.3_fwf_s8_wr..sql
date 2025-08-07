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



-- / *********************************************************************************** ******************************
-- NAME: EC_IT143_6.3_fwf_s5_wr.sql
-- PURPOSE: User-defined scalar function to extract the last name from a full ContactName string
-- MODIFICATION LOG:
-- Ver Date Author Description
-- ----- ---------- -----------
-------------------------------------------------------------------------------
-- 1.0 08/07/2025 WRIVERA 
-- ***********************************************************************************
CREATE FUNCTION dbo.fn_GetLastNameFromContactName
(
    @ContactName NVARCHAR(100)
)
RETURNS NVARCHAR(100)
AS
BEGIN
    DECLARE @LastName NVARCHAR(100);

   
    IF @ContactName IS NULL OR LEN(@ContactName) = 0
    BEGIN
        RETURN NULL;
    END

    
    SET @LastName = SUBSTRING(@ContactName, 5, LEN(@ContactName));

    RETURN @LastName;
END;
GO

SELECT 
    ContactName,
    
    
    dbo.fn_GetLastNameFromContactName(ContactName) AS LastName_UDF,
    
    
    CASE 
        WHEN CHARINDEX(' ', ContactName) > 0 THEN 
            SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName))
        ELSE
            NULL
    END AS LastName_AdHoc

FROM dbo.t_w3_schools_customers;

SELECT ContactName
FROM dbo.t_w3_schools_customers
WHERE ISNULL(dbo.fn_GetLastNameFromContactName(ContactName), '') 
      <> ISNULL(
            CASE 
                WHEN CHARINDEX(' ', ContactName) > 0 THEN 
                    SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName))
                ELSE
                    ''
            END, '')


            WITH NameComparison AS
(
 
SELECT 
        ContactName,
        dbo.fn_GetLastNameFromContactName(ContactName) AS LastName_UDF,
        CASE 
            WHEN CHARINDEX(' ', ContactName) > 0 THEN 
                SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName))
            ELSE
                NULL
        END AS LastName_AdHoc
    FROM dbo.t_w3_schools_customers
)
SELECT *
FROM NameComparison
WHERE LastName_UDF <> LastName_AdHoc
   OR (LastName_UDF IS NULL AND LastName_AdHoc IS NOT NULL)
   OR (LastName_UDF IS NOT NULL AND LastName_AdHoc IS NULL);


GO

SELECT 
    ContactName,
    
    
    dbo.fn_GetLastNameFromContactName(ContactName) AS LastName_UDF,
    
    
    CASE 
        WHEN CHARINDEX(' ', ContactName) > 0 THEN 
            SUBSTRING(ContactName, CHARINDEX(' ', ContactName) + 1, LEN(ContactName))
        ELSE
            NULL
    END AS LastName_AdHoc

FROM dbo.t_w3_schools_customers;

