# Brazilian E-Commerce Data Analysis

## 1. Project Overview

This project explores the Brazilian E-Commerce Public Dataset to analyse business performance, customer behaviour, delivery efficiency and customer satisfaction.

Using SQL and Microsoft Power BI, the project investigates key business questions, identifies trends and patterns, and presents insights through an interactive dashboard.

The analysis uses the Gold-layer tables developed in a separate [Brazilian E-Commerce Data Engineering Project](https://github.com/matshataayanda/brazillian-ecommerce-data-engineering).

## 2. Project Objectives

The analysis is divided into four key areas:

- **Sales & Order Performance:** Analyse order trends, order volumes over time, geographical distribution and delivery completion.
- **Customer Analysis:** Examine customer distribution across Brazilian states and cities, as well as average ordering activity.
- **Delivery Performance:** Evaluate delivery times, late delivery rates and differences between estimated and actual delivery times.
- **Customer Satisfaction:** Analyse review scores and explore the relationship between delivery performance and customer feedback.

Detailed business questions are available in [`docs/business_questions.md`](docs/business_questions.md).

## 3. Data Source

The project uses the Gold-layer analytical tables from the Brazilian E-Commerce Data Engineering Project.

The analytical model consists of:

- fact_orders: Order information, including purchase dates, delivery dates, delivery performance indicators and review scores. 
- dim_customers: Customer information, including geographical attributes such as city and state.                                 
- dim_products: Product-related descriptive information.                                                                        
- dim_sellers: Seller-related descriptive information.                                                                        

These structured tables provide the data used for SQL analysis and Power BI reporting.

## 4. Tools & Technologies


- PostgreSQL: Database querying and analysis               
- SQL: Data exploration and business analysis       
- DBeaver: Database management and query execution      
- Microsoft Power BI: Data visualisation and dashboard development 
- DAX: Creating calculated measures and KPIs        
- Git & GitHub: Version control and project documentation    

## 5. Analysis Methodology

The project follows two main stages:

### SQL Analysis

SQL queries were developed in PostgreSQL to investigate the business questions, calculate key metrics, examine trends and explore relationships across the four analysis categories.

The SQL scripts are organised by analysis category in the [`sql/`](sql/) folder.

### Power BI Visualisation

Microsoft Power BI was used to develop an interactive dashboard based on the analytical data.

DAX measures were created to calculate key performance indicators (KPIs), including total orders, unique customers, average delivery time, late delivery percentage and average review score.

The dashboard presents the analysis across four report pages, using KPI cards, bar charts, column charts, line charts, donut charts and scatter plots.

## 6. Power BI Dashboard

The Power BI report consists of four pages, each focusing on a different aspect of e-commerce performance.

### 6.1 Sales & Order Performance

Analyses order activity over time, order distribution across customer states and key order performance indicators.

![Sales & Order Performance](PowerBI/screenshots/sales_order_performance.png)

### 6.2 Customer Analysis

Explores customer distribution across Brazilian states and cities, including the top 10 cities by customer count and average orders per customer.

![Sales & Order Performance](PowerBI/screenshots/sales_order_performance.png)

### 6.3 Delivery Performance

Examines average delivery times, late delivery rates, delivery delays across states and actual versus estimated delivery times.

![Sales & Order Performance](PowerBI/screenshots/sales_order_performance.png)

### 6.4 Customer Satisfaction

Analyses review score distributions, customer satisfaction across states and the relationship between delivery performance and customer reviews.

![Sales & Order Performance](PowerBI/screenshots/sales_order_performance.png)

## 7. Key Findings

The analysis explores several aspects of Brazilian e-commerce performance, including:

- Order activity and geographical distribution.
- Customer concentration and ordering behaviour.
- Delivery efficiency and late delivery patterns.
- Customer review scores and their relationship with delivery performance.

Specific findings and supporting metrics will be documented following final validation of the dashboard results.

## 8. Project Limitations

The analysis is based on the available Gold-layer data model and focuses primarily on order activity, customer behaviour, delivery performance and customer reviews.

Detailed revenue analysis and comprehensive product or seller performance analysis are outside the scope of the current report due to limitations in the analytical data model.

Relationships identified in the analysis, such as the relationship between delivery delays and review scores, are interpreted as associations rather than evidence of causation.

## 9. Repository Structure

```text
brazilian-ecommerce-data-analysis/
│
├── README.md
│
├── PowerBI/
│   ├── screenshots/
│   │   ├── sales_order_performance.png
│   │   ├── customer_analysis.png
│   │   ├── delivery_performance.png
│   │   └── customer_satisfaction.png
│   │
│   └── brazilian_ecommerce_analysis.pbix
│
├── docs/
│   └── business_questions.md
│
└── sql/
    ├── sales_order_performance.sql
    ├── customer_analysis.sql
    ├── delivery_performance.sql
    └── customer_satisfaction.sql
```

## 10. Future Improvements

- Expand the analysis with additional business performance metrics.
- Extend the analytical model to support additional areas of business analysis.
- Incorporate additional data sources to provide deeper business insights.

## 11. Related Project

This project builds on the analytical data model developed in the separate Brazilian E-Commerce Data Engineering project.

[**Brazilian E-Commerce Data Engineering Project**]([INSERT_GITHUB_REPOSITORY_LINK](https://github.com/matshataayanda/brazillian-ecommerce-data-engineering))

