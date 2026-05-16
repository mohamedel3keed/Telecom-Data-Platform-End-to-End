/*
-----------------------------DIM_CUSTOMER----------------------

INSERT INTO Dim_Customer(
	customer_sk, customer_id, full_name, national_id, gender,	age, email, address, city, registration_date,	customer_status
)

SELECT 
	ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_sk,
	customer_id,
	TRIM(first_name) +' '+ TRIM(last_name) name,
	national_id,
	CASE WHEN UPPER(gender) = 'M' THEN 'Male'
		 WHEN UPPER(gender) = 'F' THEN 'Female'
		 ELSE 'Unknown'
	END gender,
	DATEDIFF(YEAR, date_of_birth, GETDATE()) AS age,
	email,
	address,
	city,
	registration_date,
	customer_status
FROM Customers

----------------------------------DIM_PLAN-------------------------------

INSERT INTO Dim_Plan(
	plan_sk, plan_id, plan_name, plan_type, monthly_fee, data_limit_mb,	minutes_limit, sms_limit
)
SELECT 
	ROW_NUMBER() OVER(ORDER BY plan_id) plan_sk,
	plan_id,
	plan_name,
	plan_type, 
	monthly_fee,
	data_limit_mb, 
	minutes_limit,
	sms_limit
FROM Service_Plans

-------------------------Dim_Cell_Tower-------------------------------

INSERT INTO Dim_Cell_Tower(
	tower_sk, tower_id,	tower_name,	city, region
)
SELECT 
	ROW_NUMBER() OVER(ORDER BY tower_id) tower_sk,
	tower_id,
	tower_name,
	city,
	region
FROM Cell_Towers

---------------------------------------Dim_Call_Type-------------------------------

INSERT INTO Dim_Call_Type(
	call_type_sk, call_type_id, call_type_name
)

SELECT
	ROW_NUMBER() OVER(ORDER BY call_type_id) call_type_sk,
	call_type_id,
	call_type_name
FROM Call_Type

-------------------------------Dim_Subscription--------------------------------------

INSERT INTO Dim_Subscription(
    sub_sk, sub_id, customer_sk, plan_sk,
    phone_number, activation_date, cancel_date, status
)

SELECT 
	ROW_NUMBER()OVER(ORDER BY S.sub_id) AS sub_sk,
	S.sub_id,
	C.customer_sk,
	P.plan_sk,
	phone_number,
	activation_date,
	CASE WHEN cancel_date IS NULL THEN '9999-12-31'
	ELSE cancel_date
	END cancel_date,
	status
FROM Subscriptions S
JOIN Dim_Customer C
ON S.customer_id = C.customer_id
JOIN Dim_Plan P
ON S.plan_id = P.plan_id


-------------------------------Dim_Date --------------------------------------

WITH DateGenerator AS(

	SELECT CAST('2022-01-01' AS DATE) AS date_val
	UNION ALL
	SELECT DATEADD(DAY,	1, date_val)
	FROM DateGenerator
	WHERE date_val < '2030-12-31'
)

INSERT INTO Dim_Date(
    date_sk, full_date, day, month, month_name, quarter, year, day_name, is_weekend
)

SELECT 

	ROW_NUMBER() OVER(ORDER BY date_val) AS date_sk,
	date_val AS full_date,
	DAY(date_val) AS day,
	MONTH(date_val) AS month,
	DATENAME(MONTH,date_val) AS month_name,
	DATEPART(QUARTER, date_val) AS quarter,
	YEAR(date_val) AS year,
	DATENAME(WEEKDAY,date_val) AS day_name,
	CASE WHEN DATEPART(WEEKDAY,date_val) IN(1,7)
	THEN 1 ELSE 0
	END is_weekend

FROM DateGenerator
OPTION(MAXRECURSION 5000) 


-------------------------------Fact_Calls--------------------------------------

INSERT INTO Fact_Calls(
	call_sk, cdr_id, date_sk, sub_sk, call_type_sk, tower_sk, receiver_number, duration_seconds, call_cost
)

SELECT

	ROW_NUMBER() OVER(ORDER BY cdr_id) AS call_sk,
	cdr_id,
	D.date_sk,
	DS.sub_sk,
	DCT.call_type_sk,
	DC.tower_sk,
	CDR.receiver_number,
	CDR.duration_seconds,
	CDR.call_cost

FROM Call_Detail_Records CDR

JOIN Dim_Date D
ON D.full_date = CAST(CDR.call_start_time AS DATE)

JOIN Dim_Subscription DS
ON CDR.sub_id =DS.sub_id

JOIN Dim_Call_Type DCT
ON CDR.call_type_id = DCT.call_type_id

JOIN Dim_Cell_Tower DC
ON CDR.tower_id = DC.tower_id


-------------------------------Fact_Calls--------------------------------------

INSERT INTO Fact_SMS (
	sms_sk,	sms_id, date_sk, sub_sk,tower_sk, receiver_number, sms_cost
)

SELECT 

	ROW_NUMBER() OVER(ORDER BY sms_id) AS sms_sk,
	sms_id, 
	D.date_sk, 
	DS.sub_id,	
	DC.tower_id, 
	receiver_number, 
	sms_cost

FROM SMS_Log SL

JOIN Dim_Date D
ON D.full_date = CAST(SL.sms_time AS DATE)

JOIN Dim_Subscription DS
ON SL.sub_id =DS.sub_id

JOIN Dim_Cell_Tower DC
ON SL.tower_id = DC.tower_id

-------------------------------Fact_Calls--------------------------------------

INSERT INTO Fact_Data_Usage (
	usage_sk, usage_id, date_sk, sub_sk,	tower_sk, data_used_mb, session_duration
)

SELECT 

	ROW_NUMBER() OVER(ORDER BY usage_id) AS usage_sk,
	usage_id, 
	D.date_sk, 
	DS.sub_id,	
	DC.tower_id, 
	data_used_mb, 
	session_duration_minutes

FROM Data_Usage_Log DUL

JOIN Dim_Date D
ON D.full_date = CAST(DUL.usage_time AS DATE)

JOIN Dim_Subscription DS
ON DUL.sub_id =DS.sub_id

JOIN Dim_Cell_Tower DC
ON DUL.tower_id = DC.tower_id


-------------------------------Fact_Invoices--------------------------------------
INSERT INTO Fact_Invoices(
	invoice_sk,
	invoice_id,
	invoice_date_sk,
	due_date_sk,
	sub_sk,	
	billing_period_start,
	billing_period_end,
	status,
	total_amount 
)
SELECT 
	ROW_NUMBER() OVER(ORDER BY invoice_id) AS invoice_sk,
	invoice_id,
	D.date_sk AS invoice_date_sk,
	DD.date_sk AS due_date_sk,
	DS.sub_sk,	
	billing_period_start,
	billing_period_end,
	I.status,
	total_amount 
FROM Invoices I

JOIN Dim_Date D
ON D.full_date = CAST(I.invoice_date AS DATE)

JOIN Dim_Date DD
ON DD.full_date = CAST(I.due_date AS DATE) 

JOIN Dim_Subscription DS
ON I.sub_id =DS.sub_id


-------------------------------Fact_Payments--------------------------------------

INSERT INTO Fact_Payments(
	payment_sk,
	payment_id,
	payment_date_sk,
	invoice_id,
	payment_method,	
	payment_status,
	amount
)


SELECT 
	ROW_NUMBER() OVER(ORDER BY payment_id) AS payment_sk,
	payment_id,
	D.date_sk AS payment_date_sk,
	invoice_id,
	payment_method,	
	payment_status,
	amount
FROM Payments P

JOIN Dim_Date D
ON D.full_date = CAST(P.payment_date AS DATE)

*/

--select * from Dim_Date