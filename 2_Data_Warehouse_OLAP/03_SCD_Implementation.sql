----- SCD Dim_Customer Type 2 -----

ALTER TABLE Dim_Customer
ADD 
    start_date  DATE,
    end_date    DATE,
    is_current  BIT

UPDATE Dim_Customer
SET 
    start_date = registration_date,
    end_date   = '9999-12-31',
    is_current = 1

UPDATE Dim_Customer
SET 
    end_date   = GETDATE(),
    is_current = 0
WHERE customer_id = 4 
AND is_current = 1


INSERT INTO Dim_Customer
VALUES (
    (SELECT MAX(customer_sk) + 1 FROM Dim_Customer),
    5,
    'Ahmed',
    '12345678901234',
    'Male',
    30,
    'ahmed@email.com',
    'Street 1',
    'Alex',
    GETDATE(),
    'Active',
    GETDATE(),
    '9999-12-31',
    1
)

----------------------------------------------------------------------------------------------

----- SCD Dim_Plan Type 1 -----

UPDATE Dim_Plan
SET monthly_fee = 50.00
WHERE plan_id = 1
