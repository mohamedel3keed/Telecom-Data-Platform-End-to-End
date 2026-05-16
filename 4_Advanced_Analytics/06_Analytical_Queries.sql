/*
Q1 — Top Subscribers by Revenue:
Find the top 10 subscribers with the highest total payments in 2024,
showing their full name, phone number, plan name, and total amount paid.

*/
/*
--Q1
SELECT 
	TOP 10
	DC.full_name,
	DS.phone_number,
	DP.plan_name,
	SUM(FP.amount) AS total_amount_paid

FROM Fact_Payments FP

JOIN Dim_Date DD
ON FP.payment_date_sk = DD.date_sk

JOIN Fact_Invoices FI
ON FP.invoice_id = FI.invoice_id

JOIN Dim_Subscription DS
ON FI.sub_sk = DS.sub_sk

JOIN Dim_Customer DC
ON DS.customer_sk = DC.customer_sk

JOIN Dim_Plan DP
ON DS.plan_sk = DP.plan_sk

WHERE DD.year = 2024
GROUP BY 	
	DC.full_name,
	DS.phone_number,
	DP.plan_name
ORDER BY total_amount_paid DESC
*/

/*
Q2 — Monthly Revenue Trend:
Show the total revenue per month for each year,along with
the difference between each month andthe previous month (Month-over-Month change).
*/
/*
WITH MonthlyRevenue AS(
	SELECT 
		DD.year,
		DD.month,
		SUM(FI.total_amount) AS total_revenue
	FROM Fact_Invoices FI
	JOIN Dim_Date DD ON FI.invoice_date_sk = DD.date_sk
	GROUP BY DD.year, DD.month
)

SELECT 
	year,
	month,
	total_revenue,
	total_revenue - ISNULL(LAG(total_revenue) OVER(ORDER BY year, month), 0) AS dif_total_revenue
FROM MonthlyRevenue

*/

/*
Q3 — Churn Rate Analysis:
Calculate the churn rate percentage for each month in 2024.
Churn = subscribers whose status changed to 'Closed' or cancel_date is not '9999-12-31'.
*/
WITH MonthlyStats AS (
    SELECT 
        DD.year,
        DD.month,
        COUNT(*) AS total_subs,
        SUM(CASE WHEN DS.status = 'Closed' 
                 AND DS.cancel_date != '9999-12-31' 
                 THEN 1 ELSE 0 END) AS churned
    FROM Dim_Subscription DS
    JOIN Dim_Date DD 
        ON CAST(DS.cancel_date AS DATE) = DD.full_date
    WHERE DD.year = 2024
    GROUP BY DD.year, DD.month
)
SELECT 
    year,
    month,
    churned,
    total_subs,
    CONCAT(
        CAST(churned * 100.0 / total_subs AS DECIMAL(5,2)), 
        '%'
    ) AS churn_rate
FROM MonthlyStats
ORDER BY year, month