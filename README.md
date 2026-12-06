# Sales Analytics Dashboard

Interactive Power BI dashboard analyzing a sample retail sales dataset across six countries during 2025. The report explores sales, profit, discounts, payment methods, product categories, store locations, and time patterns.

[View the interactive Power BI dashboard](https://app.powerbi.com/links/sTDh1hr50t?ctid=ff598870-d721-4929-ae0b-9bafbc04df2d&pbi_source=linkShare)

## Dashboard overview

The report includes five KPI measures and interactive filters for country, store location, category, payment method, and date. Its visuals cover:

- Sales by store location
- Monthly sales trends
- Discounts given versus profit
- Sales distribution by payment method
- Profit by day of week
- Total sales by category

## Key performance indicators

The following figures reflect the values observed in the current Power BI report with report filters cleared. Values are shown at dashboard-level precision.

| KPI | Dashboard value |
|---|---:|
| Total Sales | **$4.137M** |
| Total Profit | **$959.35K** |
| Total Discount Given | **$76.69K** |
| Total Orders | **3,002** |
| Average Order Value | **$1.38K** |

The dashboard uses the measures defined in the Power BI model. The displayed KPI values are presented at rounded precision; this README does not claim an independent row-level reconciliation against the original CSV files.

## Data and scope

The repository contains six country CSV files with 3,002 transaction records in total. This is a sample dataset, not live client or company data.

The source files contain anomalous records, including rows with `Product_Name = "Again"` and `Category = "Again"`. These values should be investigated before drawing definitive conclusions from category-level comparisons.

## Dashboard preview

![Sales Dashboard](assets/dashboard-screenshot.png)

## Tools and workflow

- **Excel / Power Query:** data inspection and preparation
- **Power BI:** interactive report, visualizations, and filters
- **DAX:** KPI measures and calculations
- **GitHub:** project documentation and version control

## Questions explored

- How do sales and profit vary by country, category, payment method, and time?
- Which store locations and product categories contribute to recorded sales and profit?
- How do sales and discounts vary over the year and across weekdays?
- How are sales distributed across payment methods?
- What patterns can be observed in the relationship between discounts and profit?

## Limitations

The dataset is a sample and contains data-quality anomalies. The dashboard is descriptive: geographic, category, and seasonal patterns do not establish causation, market growth, or future demand. KPI values in this README are rounded to match the report's presentation and should not be interpreted as a substitute for a documented source-to-report reconciliation.
