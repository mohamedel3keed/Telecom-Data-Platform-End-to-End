---------------------------- index on Fact_Calls Table ----------------------------
CREATE INDEX idx_fact_calls_date 
ON Fact_Calls(date_sk)

CREATE INDEX idx_fact_calls_sub 
ON Fact_Calls(sub_sk)

CREATE INDEX idx_fact_calls_tower 
ON Fact_Calls(tower_sk)

CREATE INDEX idx_fact_calls_call_type
ON Fact_Calls(call_type_sk)

---------------------------- index on Fact_SMS Table ----------------------------

CREATE INDEX idx_fact_sms_date 
ON Fact_SMS(date_sk)

CREATE INDEX idx_fact_sms_sub 
ON Fact_SMS(sub_sk)

CREATE INDEX idx_fact_sms_tower 
ON Fact_SMS(tower_sk)

---------------------------- index on Fact_Data_Usage Table ----------------------------

CREATE INDEX idx_fact_data_date 
ON Fact_Data_Usage(date_sk)

CREATE INDEX idx_fact_data_sub 
ON Fact_Data_Usage(sub_sk)

CREATE INDEX idx_fact_data_tower 
ON Fact_Data_Usage(tower_sk)

---------------------------- index on Fact_Invoices Table ----------------------------

CREATE INDEX idx_fact_invoices_date
ON Fact_Invoices(invoice_date_sk)

CREATE INDEX idx_fact_invoices_due_date 
ON Fact_Invoices(due_date_sk)

CREATE INDEX idx_fact_invoices_sub 
ON Fact_Invoices(sub_sk)

---------------------------- index on Fact_Payments Table ----------------------------

CREATE INDEX idx_fact_payment_date 
ON Fact_Payments(payment_date_sk)

--------------------------------------------------------------------------------------
