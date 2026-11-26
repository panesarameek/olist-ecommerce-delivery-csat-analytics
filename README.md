# Olist E-Commerce: Delivery SLA & Customer Satisfaction Analytics

An end-to-end Data Analytics project analyzing **96,470 delivered e-commerce orders** from the Brazilian E-Commerce Public Dataset by Olist to identify logistics bottlenecks, SLA breach rates, and the direct impact of delivery delays on customer satisfaction and escalation risk.

---

## Tech Stack & Workflow
* **Python (Pandas, NumPy):** Multi-table data merging (`orders`, `order_items`, `order_reviews`, `products`, `customers`), duplicate deduplication, feature engineering (`delivery_days`, `delay_days`, `delivery_sla_status`), and exploratory data analysis.
* **MySQL:** Bulk ingestion (`LOAD DATA LOCAL INFILE`) and SQL root-cause analysis across SLA performance, review score degradation, high-risk product categories, and state-level transit times.
* **Microsoft Power BI:** Interactive 2-page executive dashboard featuring custom DAX measures (`Total Orders`, `On-Time Delivery %`, `1-Star Review %`) and dynamic state/SLA slicers.

---

## Key Business Findings
* **SLA Performance:** Out of **96,470** delivered orders, **93.23%** were delivered on or before the estimated delivery date, with an average transit time of **12.09 days** (averaging **11.88 days** ahead of estimated SLA).
* **Impact of Delays on Escalation Risk:** Late deliveries drive an **~8x surge in severe customer dissatisfaction**—**52.49%** of late orders received a **1-star rating**, compared to just **6.58%** for on-time orders.
* **Category & Regional Bottlenecks:** High-volume categories such as `office_furniture` (**17.09%** 1-star rate) and remote northern states (`RR`, `AP`, `AM` averaging **26–29 days** transit time) represent primary targets for carrier SLA renegotiation.

---

## Executive Dashboard Previews

### Page 1: Delivery & Logistics SLA Overview
![Delivery & Logistics SLA Overview](page1_delivery_sla.png)

### Page 2: Customer Satisfaction & Escalation Analysis
![Customer Satisfaction & Escalation Analysis](page2_customer_satisfaction.png)

---

## Repository Structure
* `01_olist_data_cleaning_eda.ipynb` — Jupyter Notebook for data cleaning, merging, and SLA metric engineering.
* `02_olist_business_insights.sql` — MySQL queries for SLA breach, review impact, category, and state-level root-cause analysis.
* `03_Olist_Ecommerce_Delivery_CSAT_Dashboard.pbix` — Interactive Power BI dashboard file.
* `page1_delivery_sla.png` & `page2_customer_satisfaction.png` — Dashboard visual exports.
* `02_olist_business_insights.sql` — MySQL queries for SLA breach, review impact, category, and state-level root-cause analysis.
* `03_Olist_Ecommerce_Delivery_CSAT_Dashboard.pbix` — Interactive Power BI dashboard file.
* `page1_delivery_sla.png` & `page2_customer_satisfaction.png` — Dashboard visual exports.
