/*
	Analyze the relationship between service plans, customer subscriptions,
	call activity, and geographical regions to determine the total revenue
	generated, the number of calls, and the average call duration for each 
	service plan across different regions.

SET STATISTICS TIME ON;
SET STATISTICS IO ON;


SELECT 
	
	SP.plan_name,
	CT.region,
	COUNT(CDR.cdr_id) AS total_calls,
	AVG(CDR.duration_seconds) AS avg_call_duration,
	SUM(I.total_amount) AS total_invoice_revenue

FROM Call_Detail_Records CDR
JOIN Subscriptions S
ON CDR.sub_id=S.sub_id
JOIN Service_Plans SP
ON S.plan_id=SP.plan_id
JOIN Cell_Towers CT
ON CDR.tower_id=CT.tower_id
JOIN Invoices I
ON S.sub_id=I.sub_id
GROUP BY 
	SP.plan_name,
	CT.region
ORDER BY 
    total_invoice_revenue DESC;


SET STATISTICS TIME OFF;
SET STATISTICS IO OFF;
-------------------------------------------------------------------------
Summary 

Analytical queries on the OLTP database required multiple joins
across several tables such as Call_Detail_Records, Subscriptions,
Service_Plans, Cell_Towers, and Invoices. While these queries
provided useful insights about revenue and usage patterns, 
they suffered from performance limitations.

Execution time increased as the dataset grew due to heavy joins
and aggregation operations. Additionally, the OLTP structure
caused performance challenges such as locking during concurrent
transactions, high disk I/O from scanning large tables, and 
inefficient row-by-row processing.

Furthermore, the OLTP schema lacks pre-aggregated data and 
historical snapshots, making complex analytical queries slow
and difficult to maintain. These limitations justify the
need for a Data Warehouse optimized for analytical workloads.

*/
