Create database olist_db;
use olist_db;

DROP TABLE IF EXISTS orders_cleaned;

CREATE TABLE orders_cleaned (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(20),
    order_purchase_timestamp VARCHAR(30),
    order_approved_at VARCHAR(30),
    order_delivered_carrier_date VARCHAR(30),
    order_delivered_customer_date VARCHAR(30),
    order_estimated_delivery_date VARCHAR(30),
    total_price DECIMAL(10,2),
    total_freight DECIMAL(10,2),
    item_count INT,
    category VARCHAR(100),
    review_score DECIMAL(3,1),
    customer_city VARCHAR(100),
    customer_state VARCHAR(10),
    delivery_days INT,
    delay_days INT,
    delivery_sla_status VARCHAR(20),
    purchase_month VARCHAR(10)
);

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/Ameek/New Project/olist_cleaned_master.csv'
INTO TABLE orders_cleaned
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT COUNT(*) FROM orders_cleaned;

-- 1. Overall Delivery SLA Performance (On-Time vs Late %)
select delivery_sla_status,
Count(*) as total_orders,
Round(Count(*) * 100.0 / (Select Count(*) From orders_cleaned ), 2) as percentage
from orders_cleaned group by delivery_sla_status;

-- 2. Impact of Delivery Delay on Customer Review Scores
select delivery_sla_status,
Count(*) as total_orders,Round(Avg(review_score),2) as avg_review_score,
Sum(Case when review_score=1 then 1 else 0 end) as one_star_reviews,
Round(Sum(Case when review_score=1 then 1 else 0 end) * 100/Count(*),2) as one_star_pct 
from orders_cleaned Group by delivery_sla_status;


-- 3. Top 10 Product Categories with Highest Late Deliveries & Low Ratings
select category,Count(*) as total_orders,
Sum(Case when delivery_sla_status='Late' Then 1 else 0 end) as late_orders,
Round(sum(case when delivery_sla_status='Late' Then 1 else 0 end) * 100/Count(*), 2) as late_pct,
Round(avg(review_score),2) as avg_rating from orders_cleaned group by category 
having count(*) > 500 order by late_pct DESC limit 10;


-- 4. State-wise Delivery Bottlenecks (Top 10 States by Avg Delivery Days)
select customer_state, count(*) as total_orders,
round(avg(delivery_days),1) as avg_delivery_days,
round(avg(delay_days),1) as avg_delay_days from orders_cleaned 
group by customer_state having count(*) > 200
order by avg_delivery_days DESC limit 10;