
CREATE TABLE Service_Plans (
    plan_id INT IDENTITY(1,1) PRIMARY KEY, 
    plan_name NVARCHAR(50) NOT NULL,
    plan_type NVARCHAR(20), 
    monthly_fee DECIMAL(10, 2) NOT NULL,
    data_limit_mb INT,
    minutes_limit INT,
    sms_limit INT
);

CREATE TABLE Customers (
    customer_id INT IDENTITY(1,1) PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    national_id CHAR(14) UNIQUE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    date_of_birth DATE,
    email NVARCHAR(100) UNIQUE,
    address NVARCHAR(MAX), 
    city NVARCHAR(50),
    registration_date DATE DEFAULT GETDATE(), 
    customer_status NVARCHAR(20) DEFAULT 'Active' CHECK (customer_status IN ('Active', 'Suspended', 'Closed'))
);

CREATE TABLE Cell_Towers (
    tower_id INT IDENTITY(1,1) PRIMARY KEY,
    tower_name NVARCHAR(100) NOT NULL,
    city NVARCHAR(50) NOT NULL,
    region NVARCHAR(50)
);

CREATE TABLE Call_Type (
    call_type_id INT IDENTITY(1,1) PRIMARY KEY,
    call_type_name NVARCHAR(20)
);

CREATE TABLE Subscriptions (
    sub_id INT IDENTITY(1,1) PRIMARY KEY,
    customer_id INT FOREIGN KEY REFERENCES Customers(customer_id) ON DELETE CASCADE,
    plan_id INT FOREIGN KEY REFERENCES Service_Plans(plan_id),
    phone_number NVARCHAR(15) UNIQUE NOT NULL,
    activation_date DATE DEFAULT GETDATE(),
    cancel_date DATE,
    status NVARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'Suspended', 'Closed'))
);


CREATE TABLE Call_Detail_Records (
    cdr_id INT IDENTITY(1,1) PRIMARY KEY,
    sub_id INT NOT NULL FOREIGN KEY REFERENCES Subscriptions(sub_id),
    call_type_id INT FOREIGN KEY REFERENCES Call_Type(call_type_id),
    tower_id INT FOREIGN KEY REFERENCES Cell_Towers(tower_id),
    receiver_number NVARCHAR(15) NOT NULL,
    call_start_time DATETIME NOT NULL,
    call_end_time DATETIME NOT NULL,
    duration_seconds INT CHECK (duration_seconds >= 0),
    call_cost DECIMAL(10, 2) DEFAULT 0.0
);

CREATE TABLE Data_Usage_Log (
    usage_id INT IDENTITY(1,1) PRIMARY KEY,
    sub_id INT NOT NULL FOREIGN KEY REFERENCES Subscriptions(sub_id),
    tower_id INT FOREIGN KEY REFERENCES Cell_Towers(tower_id),
    usage_time DATETIME DEFAULT GETDATE(),
    data_used_mb DECIMAL(10,2) CHECK (data_used_mb >= 0),
    session_duration_minutes INT CHECK (session_duration_minutes >= 0)
);

CREATE TABLE SMS_Log (
    sms_id INT IDENTITY(1,1) PRIMARY KEY,
    sub_id INT NOT NULL FOREIGN KEY REFERENCES Subscriptions(sub_id),
    tower_id INT FOREIGN KEY REFERENCES Cell_Towers(tower_id),
    receiver_number NVARCHAR(15) NOT NULL,
    sms_time DATETIME DEFAULT GETDATE(),
    sms_cost DECIMAL(10, 2) DEFAULT 0.0
);

CREATE TABLE Invoices (
    invoice_id INT IDENTITY(1,1) PRIMARY KEY,
    sub_id INT NOT NULL FOREIGN KEY REFERENCES Subscriptions(sub_id),
    invoice_date DATE DEFAULT GETDATE(),
    billing_period_start DATE,
    billing_period_end DATE,
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    due_date DATE,
    status NVARCHAR(20) CHECK (status IN ('Paid', 'Unpaid', 'Overdue'))
);

CREATE TABLE Payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    invoice_id INT FOREIGN KEY REFERENCES Invoices(invoice_id),
    payment_date DATETIME DEFAULT GETDATE(),
    amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
    payment_method NVARCHAR(20) CHECK (payment_method IN ('Credit Card', 'Wallet', 'Branch')),
    payment_status NVARCHAR(20) DEFAULT 'Success'
);


