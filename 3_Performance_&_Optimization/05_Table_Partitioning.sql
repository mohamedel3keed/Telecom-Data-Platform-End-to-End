CREATE PARTITION FUNCTION pf_yearly (DATE)
AS RANGE RIGHT FOR VALUES(
    '2021-01-01',
    '2022-01-01', 
    '2023-01-01',
    '2024-01-01'
)

CREATE PARTITION SCHEME ps_date_yearly
AS PARTITION pf_yearly
ALL TO ([PRIMARY])


CREATE TABLE Fact_Calls_Partitioned (
    call_sk          INT,
    date_sk          INT,
    sub_sk           INT,
    call_type_sk     INT,
    tower_sk         INT,
    receiver_number  VARCHAR(20),
    duration_seconds INT,
    call_cost        DECIMAL(10,2),
    call_date        DATE
) ON ps_date_yearly(call_date)