-- queries
USE coffee_shop;

-- Q1.  How much money has the business made, from how many sales, and what does a customer spend per sale?
SELECT ROUND(SUM(transaction_qty*unit_price),2) AS revenue, COUNT(*) AS sales,
       ROUND(AVG(transaction_qty*unit_price),2) AS avg_bill FROM transactions;

-- Q2.  How many items must we have sold, to help plan stock?
SELECT SUM(transaction_qty) AS items_sold FROM transactions;

-- Q3. How often do customers place high-value orders (above 10)?
SELECT COUNT(*) AS big_bills FROM transactions WHERE transaction_qty*unit_price > 10;

-- Q4.  How much did we earn in June, the latest month?
SELECT ROUND(SUM(transaction_qty*unit_price),2) AS june_revenue FROM transactions
WHERE transaction_date BETWEEN '2023-06-01' AND '2023-06-30';

-- Q5.  What price range do we offer, from the cheapest to the costliest item?
SELECT MIN(unit_price) AS lowest, MAX(unit_price) AS highest FROM transactions;

-- ===== INTERMEDIATE =====
-- Q6.  Which store earns the most, so we know where performance is strongest?
SELECT s.store_location, ROUND(SUM(t.transaction_qty*t.unit_price),2) AS revenue
FROM transactions t JOIN stores s ON s.store_id=t.store_id
GROUP BY s.store_location ORDER BY revenue DESC;

-- Q7,Which product categories should we focus on for revenue?
SELECT p.product_category, ROUND(SUM(t.transaction_qty*t.unit_price),2) AS revenue
FROM transactions t JOIN products p ON p.product_id=t.product_id
GROUP BY p.product_category ORDER BY revenue DESC;

-- Q8.Which time of day should get the most staff and stock?
SELECT CASE WHEN HOUR(transaction_time) < 11 THEN 'Morning (before 11)'
            WHEN HOUR(transaction_time) < 16 THEN 'Afternoon (11-16)'
            ELSE 'Evening (16 onwards)' END AS time_slot,
       ROUND(SUM(transaction_qty*unit_price),2) AS revenue
FROM transactions GROUP BY time_slot ORDER BY revenue DESC;

-- Q9.  Do we earn more per day on weekdays or weekends?
SELECT CASE WHEN DAYOFWEEK(transaction_date) IN (1,7) THEN 'Weekend' ELSE 'Weekday' END AS day_kind,
       ROUND(SUM(transaction_qty*unit_price)/COUNT(DISTINCT transaction_date),2) AS revenue_per_day
FROM transactions GROUP BY day_kind;

-- Q10.  Are there any products that never sell and could be removed?
SELECT p.product_id, p.product_detail FROM products p
LEFT JOIN transactions t ON t.product_id=p.product_id
WHERE t.transaction_id IS NULL;

-- ===== ADVANCED =====
-- Q11.  Is the business growing month to month?
WITH m AS (
  SELECT MONTH(transaction_date) AS month_no, SUM(transaction_qty*unit_price) AS revenue
  FROM transactions GROUP BY month_no)
SELECT month_no, ROUND(revenue,2) AS revenue,
       ROUND(100*(revenue-LAG(revenue) OVER (ORDER BY month_no))/LAG(revenue) OVER (ORDER BY month_no),1) AS growth_pct
FROM m ORDER BY month_no;

-- Q12. What are the top 3 products in each store that must always be in stock?
WITH x AS (
  SELECT s.store_location, p.product_id, p.product_detail, p.size,
         SUM(t.transaction_qty*t.unit_price) AS revenue
  FROM transactions t JOIN stores s ON s.store_id=t.store_id
  JOIN products p ON p.product_id=t.product_id
  GROUP BY s.store_location, p.product_id, p.product_detail, p.size),
r AS (SELECT x.*, RANK() OVER (PARTITION BY store_location ORDER BY revenue DESC) AS rnk FROM x)
SELECT * FROM r WHERE rnk <= 3 ORDER BY store_location, rnk;

-- Q13.  How much does each category contribute to total revenue?
SELECT p.product_category,
       ROUND(100*SUM(t.transaction_qty*t.unit_price)/SUM(SUM(t.transaction_qty*t.unit_price)) OVER (),1) AS share_pct
FROM transactions t JOIN products p ON p.product_id=t.product_id
GROUP BY p.product_category ORDER BY share_pct DESC;

-- Q14.  Which products earn more than the average product and deserve promotion?
SELECT product_id, ROUND(SUM(transaction_qty*unit_price),2) AS revenue FROM transactions
GROUP BY product_id
HAVING SUM(transaction_qty*unit_price) >
  (SELECT SUM(transaction_qty*unit_price)/COUNT(DISTINCT product_id) FROM transactions)
ORDER BY revenue DESC;

-- Q15. How is total revenue building up day by day?
SELECT transaction_date, ROUND(SUM(transaction_qty*unit_price),2) AS daily_revenue,
       ROUND(SUM(SUM(transaction_qty*unit_price)) OVER (ORDER BY transaction_date),2) AS running_total
FROM transactions GROUP BY transaction_date ORDER BY transaction_date;

