# Sales Analytics Dashboard

An interactive Power BI report exploring a sample retail sales dataset across six countries during 2025. The project focuses on sales performance, profitability, discounts, payment methods, product categories, store locations, and time-based patterns.

**[Open the interactive Power BI dashboard](https://app.powerbi.com/links/sTDh1hr50t?ctid=ff598870-d721-4929-ae0b-9bafbc04df2d&pbi_source=linkShare)**

**[View the PostgreSQL sales queries](sql/sales_analysis.sql)** *(original exported notes also kept in [PDF](assets/sales_dashboard_queries.pdf))*

![Sales Dashboard](assets/dashboard-screenshot.png)

## Project at a glance

- **3,002** transaction records across six country CSV files
- **6** interactive report visuals
- **5** headline KPIs
- **5** report slicers for exploring the data
- Reporting period: **January–December 2025**

This is a portfolio project built with sample data; it is not a live business reporting system.

## Dashboard KPIs

The values below reflect the current Power BI report with report filters cleared. They are intentionally rounded to the precision used for portfolio-level reporting.

| KPI | Dashboard value |
|---|---:|
| Total Sales | **$4.137M** |
| Total Profit | **$959.35K** |
| Total Discount Given | **$76.69K** |
| Total Orders | **3,002** |
| Average Order Value | **$1.38K** |

The report calculates these KPIs from measures in the Power BI data model. The figures above describe the published report; they should not be treated as a separate, independently certified reconciliation of every source-file row.

## What the report shows

| Visual | Business question |
|---|---|
| **Sales by Store Location** (map) | How are sales distributed geographically by country and store location? |
| **Monthly Sales Trends** (line chart) | How does sales performance change throughout the year? |
| **Discounts Given vs Profit** (scatter chart) | How do discounts and profit relate across countries and cities, with bubble size representing order volume? |
| **Sales by Payment Method** (donut chart) | How is sales value distributed across payment methods? |
| **Profit by Day of Week** (column chart) | Which weekdays contribute more to recorded profit? |
| **Total Sales by Category** (bar chart) | How does sales value compare across product categories? |

### Interactive filters

Users can filter the report by:

- Country
- Store Location
- Category
- Payment Method
- Date

The KPI measures respond to these report filters, allowing users to explore different segments without navigating away from the report page.

## Data and metric definitions

The dataset is split into six country-level CSV files: Canada, China, India, Nigeria, the UK, and the US. The combined source contains 3,002 transaction records.

The main business metrics are interpreted as follows:

- **Total Sales:** sum of transaction-level net sales (`Total Amount`) in the Power BI model.
- **Total Profit:** sum of the transaction-level `Profit` field in the model.
- **Total Discount Given:** sum of `Discount Applied`.
- **Total Orders:** distinct count of `Transaction ID`.
- **Average Order Value (AOV):** Total Sales divided by Total Orders.

The Power BI measures use these DAX definitions:

```dax
Total Sales =
SUM('public Sales Data'[Total Amount])

Total Profit =
SUM('public Sales Data'[Profit])

Total Discount Given =
SUM('public Sales Data'[Discount Applied])

Total Orders =
DISTINCTCOUNT('public Sales Data'[Transaction ID])

Average Order Value =
DIVIDE([Total Sales], [Total Orders], 0)
```

## Data quality considerations

Data validation identified values that deserve attention before making operational decisions:

- The source files include the category value **Again**, which is outside the six expected product categories. It is retained as a data-quality item to investigate rather than silently removed.
- The original CSV audit identified two incomplete numeric source fields. The corresponding records were observed with populated values in the Power BI model, so the source-to-model treatment should be documented and reconciled before claiming that the raw files and model are identical.
- Profitability analysis should account for transactions with negative profit; a negative result can occur when discounts exceed the pre-discount margin and is not automatically a data error.

These caveats are important when interpreting category-level results and reconciling report totals with the original files.

## Tools and workflow

- **Power BI:** interactive report design, visuals, slicers, and KPI presentation
- **DAX:** aggregation and business metric measures
- **Excel / Power Query:** data inspection and preparation
- **PostgreSQL:** data preparation, data-quality checks, and sales/profit analysis; see [sql/sales_analysis.sql](sql/sales_analysis.sql) *(cleaned `.sql` version fixing a `+` vs `*` cost-formula typo that appeared in the original exported PDF notes)*
- **GitHub:** project versioning and documentation

## Analytical questions explored

- Which countries and store locations contribute most to recorded sales?
- How does sales performance vary by month?
- How are sales distributed across payment methods?
- Which product categories contribute the most sales?
- How does recorded profit vary by weekday?
- What patterns appear between discounts, profit, geography, and order volume?

## Limitations

This is a descriptive analysis of a sample dataset. The visuals show patterns and relationships in the available records; they do not establish causation, prove market growth, or forecast future demand. The source-to-model handling of incomplete values and the anomalous **Again** category should be resolved before using the results for operational or financial decisions.
