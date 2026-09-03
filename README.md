
# Adventure Works Sales Performance and Customer Churn Diagnostics

## Project Overview
This project delivers data-driven solutions for an executive leadership team looking to scale retail operations and address customer retention drop-offs. Using the Adventure Works database, I built a modular data pipeline that optimizes a highly normalized database schema into an analytical reporting layer. 

The project solves two specific business problems:
1. Identifying high-value customer segments using an automated RFM (Recency, Frequency, Monetary) behavior model.
2. Conducting diagnostic root-cause analysis on the "Lost" customer segment to identify precisely why they stopped buying from the company.

## Database Architecture and Skills Demonstrated
- Database Engine: Microsoft SQL Server (T-SQL)
- Advanced Query Techniques: Window Functions (NTILE, OVER), Common Table Expressions (CTEs), Subqueries, and Conditional Aggregations.
- Data Warehousing Concepts: Creating database views to establish reusable semantic layers for downstream Business Intelligence tools like Power BI or Tableau.

1. SEGMENTING THE ONLINE ORDERS VS IN STORE PURCHASES

2. FETCHED NECESSARY COLUMNS  FOR THE SALES PERFORMANCE TABLE WHICH IS INCORPORATED INTO VIEW FOR FASTER  QUERY (AN EXAMPLE OF YOY SALES) IS GIVEN BELOW THIS STEP

3. THEN WE PROGRESS INTO OUR  RFM(RECENCY OF PURCHASE, FREQUENCY OF PURCHASE AND MONETARY VALUE OF PURCHASES) SEGMENTATION. THIS PROCESS INVOLVES IN 

4. IN THIS PROCESS WE COMBINE BOTH VIEW AND COMMON TABLE EXPRESSION FOR OPTIMIZED QUERIES.

5. THEN THE R_SCORE,F_SCORE AND M_SCORE VALUES ARE CALCULATED USINF "NTILE" WINDOW FUNCTION. THE VALUES ARE RANGED FROM (1 - LOW TO 5 - HIGH)

6. THEN BASED ON THAT WE START THE CUSTOMER IDENTIFICATION  AS CHAMPIONS, ACTIVE BUYERS, HIGH RISK OF CHURN, LOST, NEW CUSTOMERS BASED ON THE RFM SCORES BASED ON CERTAIN CONDITIONS WITHIN THE CASE STATEMENT

7. NEXT WE START TO UNDERSTAND THE LOST CUSTOMERS TO UNDERSTAND WHICH PRODUCT CAUSED THE CHURN TO HELP THEM PREVENT FUTURE CHURNS. THE PRODUCTS, SHIPMENT DELAY AND LOSS OF REVENUE DUE  TO CHURN IS FOUND OUT

8. WITH THIS WE CAN CLOSELY MONITOR THE REVEIWS OF THE PRODUCTS THAT CAUSED THE CHURN,  AND HELPS THEM TO UNDERSTAND THE DEFECTS AND RECTIFY IT TO HOLD THE AT RISK CUSTOMERS
