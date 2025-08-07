-- How do I track when a record was last modified?
pending 
-- How do I track who last modified a record?

--- I know to track when and who last modified a record, I need two columns (LastModifiedDate` and LastModifiedBy).
-- The next step is to create a trigger that automatically updates these columns whenever the record changes.

-- how to create a trigger - https://learn.microsoft.com/es-es/sql/t-sql/statements/create-trigger-transact-sql?view=sql-server-ver17
ALTER TABLE dbo.t_w3_schools_customers
ADD LastModifiedDate DATETIME NULL,
    LastModifiedBy NVARCHAR(128) NULL;

CREATE TRIGGER trg_UpdateAudit_t_w3_schools_customers
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET LastModifiedDate = GETDATE(),
        LastModifiedBy = SUSER_SNAME()
    FROM dbo.t_w3_schools_customers c
    INNER JOIN inserted i ON c.CustomerID = i.CustomerID;
END;


UPDATE dbo.t_w3_schools_customers 
    SET
        last_modified_date = GETDATE()
WHERE my_message IN
(
    SELECT DISTINCT
        my_message
       FROM Inserted

   );

-- / *********************************************************************************** ******************************
-- NAME: EC_IT143_6.3_fwt_s4_wr.sql
-- PURPOSE: AFTER UPDATE trigger to track last modification date and user
-- MODIFICATION LOG:
-- Ver Date Author Description
-- ----- ---------- -----------
-------------------------------------------------------------------------------
-- 1.0 08/07/2025 WRIVERA 
-- ***********************************************************************************

CREATE TRIGGER trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

CREATE TRIGGER trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE c
    SET LastModifiedDate = GETDATE()
    FROM dbo.t_w3_schools_customers c
    INNER JOIN inserted i ON c.CustomerID = i.CustomerID;
END;
GO

-- . Check current values for a specific customer
SELECT CustomerID, ContactName, LastModifiedDate, LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;  -- Use an existing CustomerID

-- 2. Update that customer's record to fire the trigger
UPDATE dbo.t_w3_schools_customers
SET ContactName = ContactName + ' Test'  -- Modify something simple
WHERE CustomerID = 1;

-- 3. Check if the trigger updated audit columns
SELECT CustomerID, ContactName, LastModifiedDate, LastModifiedBy
FROM dbo.t_w3_schools_customers
WHERE CustomerID = 1;

ALTER EC_IT143_DA CURRENT SET RECURSIVE_TRIGGERS OFF;

DROP TRIGGER IF EXISTS trg_UpdateLastModified;
GO

CREATE TRIGGER trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Prevent recursion by skipping if audit columns are updated
    IF UPDATE(LastModifiedDate) OR UPDATE(LastModifiedBy)
        RETURN;

    UPDATE c
    SET LastModifiedDate = GETDATE(),
        LastModifiedBy = SUSER_SNAME()
    FROM dbo.t_w3_schools_customers c
    INNER JOIN inserted i ON c.CustomerID = i.CustomerID;
END;
GO

ALTER TRIGGER trg_UpdateLastModified
ON dbo.t_w3_schools_customers
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(LastModifiedDate) OR UPDATE(LastModifiedBy)
        RETURN;

    UPDATE c
    SET LastModifiedDate = GETDATE(),
        LastModifiedBy = 
    FROM dbo.t_w3_schools_customers c
    INNER JOIN inserted i ON c.CustomerID = i.CustomerID;
END;
GO

