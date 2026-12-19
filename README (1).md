# Food Delivery Performance and Customer Satisfaction Analytics

## Project Overview
This project analyzes food delivery order data to understand order activity, revenue, delivery outcomes, delivery time and customer ratings. The analysis workflow uses Excel, MySQL, Python and Power BI.

## Project Objectives
- Measure total orders, total order amount and average order amount.
- Compare delivered and cancelled orders.
- Explore delivery-time patterns.
- Analyze customer ratings and food-category performance.
- Compare order volume across cities and restaurants.
- Present findings through an interactive Power BI report.

## Dataset
- **Records:** 1,000
- **Columns:** 11
- **Date coverage:** 02 Jan 2025 to 31 Dec 2025
- **Main fields:** Order ID, Order Date, Customer ID, City, Restaurant, Food Category, Order Amount, Delivery Time (min), Customer Rating, Delivery Status and Payment Mode.

## Tools and Technologies
- **Microsoft Excel:** data review and preparation.
- **MySQL:** SQL-based data checks, grouping, aggregation and analysis.
- **Python:** Pandas, NumPy, Matplotlib and Seaborn for exploration and visualization.
- **Power BI:** interactive dashboard and visual reporting.

## Analysis Performed

### MySQL
The SQL script includes queries for:
- Table inspection, record count and schema description.
- Missing-value and duplicate checks.
- Orders by delivery status, payment mode, food category, city and restaurant.
- Average order amount, delivery time and customer rating.
- Average rating and delivery time by delivery status.
- Revenue by food category, daily order counts and top customers.

### Python
The Python script:
- Loads and inspects the CSV dataset.
- Checks shape, data types, missing values and descriptive statistics.
- Calculates order and revenue KPIs.
- Creates charts for city orders, delivery status, category revenue, customer ratings, city-wise delivery time, monthly orders, restaurant revenue and category-wise average rating.

### Power BI
The Power BI report is used to explore key metrics and compare delivery status, city, food category, restaurant and customer-rating patterns. It includes KPI cards and interactive visuals/filters.

## Key Findings
- **Total orders:** 1,000
- **Total order amount:** 950,029.21
- **Average order amount:** 950.03
- **Delivered orders:** 919 (91.9%)
- **Cancelled orders:** 81 (8.1%)
- **Average customer rating:** 3.99 / 5
- **Average delivery time in the CSV:** 34.73 minutes, including zero values.
- **Highest order-volume city:** Kottayam (180 orders).
- **Highest revenue food category:** Indian (280,857.55).

## Recommendations and Suggestions
1. Review cancelled orders to identify the reasons behind cancellations and reduce avoidable failures.
2. Validate the 81 zero delivery-time entries before using delivery-time averages for operational decisions.
3. Monitor delivery performance by city and restaurant and investigate delays or inconsistent performance.
4. Use customer ratings to identify restaurants or food categories that may benefit from service-quality improvements.
5. Review revenue and order trends together when planning promotions, staffing and restaurant partnerships.
6. Track KPIs regularly in Power BI to measure whether operational changes improve performance.

## Data Quality Note
The supplied CSV has no blank cells. However, 81 rows contain a delivery time of 0 minutes. These values may represent unavailable or non-applicable delivery times and should be verified before interpreting the overall average delivery time. The City field also contains 5 rows labelled `unknown`; these should be checked if city-level reporting needs to be complete.

## Project Files
Suggested repository structure:
```text
Food-Delivery-Analytics/
├── README.md
├── Food_Delivery_Analytics.pbix
├── Food_Delivery_Project.sql
├── food_delivery.py
├── foods_delivery_fix.csv
├── Food_Delivery_Analytics_Presentation.pptx
└── images/
    └── dashboard_screenshot.png
```

## Conclusion
This project demonstrates an end-to-end data analytics workflow, from preparing and querying data to Python analysis and Power BI reporting. It provides a structured view of food delivery performance and customer satisfaction and highlights areas for further investigation.
