-- Transaction (CRUD Operations)
-- insert
INSERT INTO Call_Detail_Records
(sub_id, call_type_id, tower_id, receiver_number, call_start_time, call_end_time, duration_seconds, call_cost) 
VALUES
(6, 1, 2, '00120232501', '2026-04-21 15:00:00', '2026-04-21 15:10:00', 600, 30.00)

-- update
UPDATE  CUSTOMERS
SET CITY ='Cairo'
where CUSTOMER_id = 7