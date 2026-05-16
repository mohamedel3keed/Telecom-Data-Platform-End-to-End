/*
------------------------------DIM_CUSTOMER----------------------------

CREATE TABLE Dim_Customer (
    customer_sk     INT PRIMARY KEY,
    customer_id     INT,           -- Business Key
    full_name       VARCHAR(100),
    national_id     VARCHAR(20),
    gender          VARCHAR(10),
    age             INT,
    email           VARCHAR(100),
    address         VARCHAR(200),
    city            VARCHAR(50),
    registration_date DATE,
    customer_status VARCHAR(20)
)

---------------------------DIM_PLAN----------------------------

CREATE TABLE Dim_Plan(
	plan_sk			INT PRIMARY KEY,
	plan_id			INT,
	plan_name		VARCHAR(100),
	plan_type		VARCHAR(50), 
	monthly_fee		DECIMAL(10, 2),
	data_limit_mb	INT, 
	minutes_limit	INT ,
	sms_limit		INT
)


----------------------------DIM_TOWER-----------------------

CREATE TABLE Dim_Cell_Tower(
	tower_sk INT PRIMARY KEY,
	tower_id INT,
	tower_name VARCHAR(100),
	city VARCHAR(50),
	region VARCHAR(50)
)


------------------------------Dim_Call_Type----------------------------

CREATE TABLE Dim_Call_Type(
	call_type_sk INT PRIMARY KEY,
	call_type_id INT,
	call_type_name VARCHAR(100)

)


------------------------------Dim_Subscription----------------------------


CREATE TABLE Dim_Subscription(
	sub_sk INT PRIMARY KEY,
	sub_id INT ,
	customer_sk INT ,
	plan_sk INT ,
	phone_number VARCHAR(20),
	activation_date DATE,
	cancel_date DATE, 
	status VARCHAR(50)
)
 ---- ADD FOREIGN  KEY ----

ALTER TABLE Dim_Subscription
ADD CONSTRAINT customer_sk FOREIGN  KEY (customer_sk) REFERENCES Dim_Customer(customer_sk)
ALTER TABLE Dim_Subscription
ADD CONSTRAINT plan_sk FOREIGN  KEY (plan_sk) REFERENCES Dim_Plan(plan_sk)


------------------------------Dim_Date ----------------------------

CREATE TABLE Dim_Date(
    date_sk     INT PRIMARY KEY,
    full_date   DATE,
    day         INT,
    month       INT,
    month_name  VARCHAR(20),
    quarter     INT,
    year        INT,
    day_name    VARCHAR(20),
    is_weekend  BIT
)


------------------------------Fact_Calls----------------------------

CREATE TABLE Fact_Calls(
	
	call_sk				INT PRIMARY KEY,
	cdr_id				INT, -- Degenerate dimension 
	date_sk				INT,
	sub_sk				INT, 
	call_type_sk		INT,
	tower_sk			INT,
	receiver_number		VARCHAR(20), --(Degenerate Dim)
	duration_seconds	INT,
	call_cost			DECIMAL(10,2),
	call_count			INT DEFAULT 1,

	FOREIGN  KEY (date_sk) REFERENCES Dim_Date(date_sk),
	FOREIGN  KEY (sub_sk) REFERENCES Dim_Subscription(sub_sk),
	FOREIGN  KEY (call_type_sk) REFERENCES Dim_Call_Type(call_type_sk),
	FOREIGN  KEY (tower_sk) REFERENCES Dim_Cell_Tower(tower_sk)
)

------------------------------Fact_SMS----------------------------

CREATE TABLE Fact_SMS (

	sms_sk			INT PRIMARY KEY,
	sms_id			INT, --(Degenerate Dim)
	date_sk			INT,
	sub_sk			INT,
	tower_sk		INT,
	receiver_number	VARCHAR(20), --(Degenerate Dim)
	sms_cost		DECIMAL(10, 2),
	sms_count		INT DEFAULT 1

	FOREIGN  KEY (date_sk) REFERENCES Dim_Date(date_sk),
	FOREIGN  KEY (sub_sk) REFERENCES Dim_Subscription(sub_sk),
	FOREIGN  KEY (tower_sk) REFERENCES Dim_Cell_Tower(tower_sk)
)
 
------------------------------Fact_Data_Usage----------------------------

CREATE TABLE Fact_Data_Usage (

	usage_sk			INT PRIMARY KEY,
	usage_id			INT, --(Degenerate Dim)
	date_sk				INT,
	sub_sk				INT,
	tower_sk			INT,
	data_used_mb		DECIMAL(10 , 2),
	session_duration	INT,
	session_count		INT DEFAULT 1

	FOREIGN  KEY (date_sk) REFERENCES Dim_Date(date_sk),
	FOREIGN  KEY (sub_sk) REFERENCES Dim_Subscription(sub_sk),
	FOREIGN  KEY (tower_sk) REFERENCES Dim_Cell_Tower(tower_sk)
)


------------------------------Fact_Invoices----------------------------


CREATE TABLE Fact_Invoices(
	invoice_sk				INT PRIMARY KEY,
	invoice_id				INT,--(Degenerate Dim)
	invoice_date_sk			INT,
	due_date_sk				INT,
	sub_sk					INT,	
	billing_period_start	DATE,
	billing_period_end		DATE,
	status					VARCHAR(50),
	total_amount			DECIMAL(10 , 2),
	
	FOREIGN  KEY (invoice_date_sk) REFERENCES Dim_Date(date_sk),
	FOREIGN  KEY (due_date_sk) REFERENCES Dim_Date(date_sk),
	FOREIGN  KEY (sub_sk) REFERENCES Dim_Subscription(sub_sk)
)



------------------------------Fact_Payments----------------------------

CREATE TABLE Fact_Payments(
	payment_sk			INT PRIMARY KEY,
	payment_id			INT, -- Degenerate Dimensions
	payment_date_sk		INT,
	invoice_id			INT, -- Degenerate Dimensions
	payment_method		VARCHAR(100),	
	payment_status		VARCHAR(100),
	amount				DECIMAL(10 , 2),

	FOREIGN  KEY (payment_date_sk) REFERENCES Dim_Date(date_sk)	
)


*/ 
