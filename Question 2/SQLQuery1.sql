CREATE TABLE Campaign_Q2 (
    ID          INT PRIMARY KEY,
    Name        NVARCHAR(100),
    Budget      DECIMAL(18,2),
    Update_Date DATE
);

INSERT INTO Campaign_Q2 VALUES
(1001, 'Summer Ads', 10000, '2026-01-01'),
(1002, 'Winter Ads', 15000, '2026-01-01'),
(1003, 'Spring Ads', 20000, '2026-01-01');


CREATE TABLE Campaign_Q2_Target (
    Surrogate_Key     INT IDENTITY(1,1) PRIMARY KEY,
    ID                INT,
    
    -- Type 2: current values (always up to date)
    Current_Name      NVARCHAR(100),
    Current_Budget    DECIMAL(18,2),
    
    -- Type 3: previous values (one step back)
    Previous_Name     NVARCHAR(100),
    Previous_Budget   DECIMAL(18,2),
    
    -- Type 2: historical tracking
    Start_Date        DATE,
    End_Date          DATE,
    Is_Current        BIT,          -- 1 = active row, 0 = historical
    
    Update_Date       DATE
);

CREATE TABLE ETL_Control (
    TableName VARCHAR(50),
    LastLoadDate DATETIME
);

INSERT INTO ETL_Control (TableName, LastLoadDate) 
VALUES ('Campaign_Q2', '1900-01-01'); -- Default start date


ALTER TABLE Campaign_Q2_Target
DROP COLUMN Previous_Name, Previous_Budget;

delete from [dbo].[Campaign_Q2_Target]

select * from Campaign_Q2_Target

ALTER TABLE Campaign_Q2_Target
ADD Previous_Name NVARCHAR(100) NULL,
    Previous_Budget DECIMAL(18,2) NULL;