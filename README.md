# Classic Models — Sales & Profitability Analysis

End-to-end analysis of the **Classic Models** sample database (a scale-model vehicle wholesaler), covering SQL-based data extraction, an Excel overview, and an interactive Power BI dashboard.

## 📁 Project Structure

```
classic-models-analysis/
├── sql/
│   └── classic_models_analysis.sql      # Business-question-driven SQL queries
├── powerbi/
│   └── Classic_Models_Sales_Dashboard.pbix
├── excel/
│   └── Classic_Models_Excel_Overview.xlsx
└── screenshots/
    ├── Dashboard_Page1_Sales_Overview.pdf
    └── Dashboard_Page2_NetProfit.pdf
```

## 🎯 Objective

Simulate a real analyst workflow: take business questions from stakeholders, answer them in SQL, and turn the results into a decision-ready Power BI dashboard.

## 🧠 Business Questions Answered (SQL)

1. **2004 Sales Breakdown** — Sales value, cost of sales, and net profit by product, country, and city.
2. **Cross-selling patterns** — Which product lines are commonly ordered together in the same order.
3. **Credit limit segmentation** — Customer sales grouped into credit limit bands (<75K, 75–100K, 100–150K, >150K).
4. **Repeat purchase behavior** — A running comparison of each customer's sales against their previous order, using `LAG()` and `ROW_NUMBER()`, to test whether first-time customers spend more.
5. **Regional fulfillment view** — Sales by customer location vs. servicing office location.
6. **Shipping risk report** — Orders at risk of late delivery from a 3-day weather-related shipping delay, using `DATE_ADD` and conditional flags.

**SQL techniques used:** CTEs (including chained/nested CTEs), window functions (`ROW_NUMBER`, `LAG`), `CASE WHEN` bucketing, multi-table joins, self-joins, date arithmetic.

## 📊 Power BI Dashboard

Two-page interactive dashboard with:
- KPI cards: Total Sales ($9.6M), Count of Unique Orders (326), Avg Order Value (29.46K)
- Net Profit by Product Line and by Country
- Net Profit vs. Cost of Sales scatter plot
- Geographic sales map
- Month-over-month sales trend with YTD tracking
- Date range and product slicers for interactive filtering

See `/screenshots` for static previews, or open the `.pbix` file in Power BI Desktop to interact with it directly.

## 📈 Key Insights

- **Classic Cars** is the top-performing product line by net profit (1.53M), nearly double the next closest line (Vintage Cars, 0.74M).
- The **USA** is the dominant market by a wide margin, followed by Spain and France.
- Net profit tracks tightly with cost of sales, suggesting consistent margins across order sizes rather than volume-driven discounting.
- November was consistently the strongest sales month across both 2003 and 2004, pointing to a seasonal/holiday-driven demand pattern.

## 🛠️ Tools Used

`MySQL` · `Power BI Desktop` · `Excel`

---
*Part of my data analytics portfolio — see my other projects for SQL practice, Python EDA, and additional Power BI dashboards.*
