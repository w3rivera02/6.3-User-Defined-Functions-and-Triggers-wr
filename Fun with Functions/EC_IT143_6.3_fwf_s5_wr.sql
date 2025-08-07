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

